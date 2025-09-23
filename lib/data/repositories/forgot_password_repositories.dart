import '../../core/client.dart';
import '../../core/utils/result.dart';
import '../models/forgot_password_models/reset_password_email.dart';
import '../models/forgot_password_models/reset_password_reset.dart';
import '../models/forgot_password_models/reset_password_verify.dart';

class ForgotPasswordRepository {
  ForgotPasswordRepository({
    required ApiClient client,
  }) : _client = client;

  final ApiClient _client;

  Future<Result<String>> forgotEmail({required ResetPasswordEmail data}) async {
    var response = await _client.post("/auth/reset-password/email", data: data.toJson());
    return response.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success),
    );
  }

  Future<Result<bool>> forgotCode({required ResetPasswordVerify data}) async {
    var response = await _client.post("/auth/reset-password/verify", data: data.toJson());
    return response.fold(
      (error) => Result.error(error),
      (success) => Result.ok(true),
    );
  }

  Future<Result<Map<String,dynamic>>> forgotReset({required ResetPassword data}) async {
    var response = await _client.post("/auth/reset-password/reset", data: data.toJson());
    return response.fold(
          (error) => Result.error(error),
          (success) => Result.ok(success),
    );
  }
}
