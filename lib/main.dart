import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'core/auth_interceptor.dart';
import 'core/client.dart';
import 'core/constants.dart';
import 'core/router/router.dart';
import 'core/utils/themes.dart';
import 'data/repositories/address_repository.dart';
import 'data/repositories/auth_repostories.dart';
import 'data/repositories/card_repository.dart';
import 'data/repositories/cart_repository.dart';
import 'data/repositories/categories_repositories.dart';
import 'data/repositories/forgot_password_repositories.dart';
import 'data/repositories/notifications_repositories.dart';
import 'data/repositories/order_repository.dart';
import 'data/repositories/product_repositories.dart';
import 'data/repositories/reviews_repositories.dart';
import 'data/repositories/user_repositories.dart';
import 'features/address/managers/address_cubit.dart';
import 'features/card/managers/card_cubit.dart';
import 'features/common/managers/app_theme_view_model.dart';
import 'features/common/managers/cart_cubit.dart';
import 'features/common/managers/like_cubit.dart';
import 'features/order/managers/order_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final themes = AppThemes();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 844),
      child: MultiBlocProvider(
        providers: [
          RepositoryProvider(create: (context) => FlutterSecureStorage()),
          RepositoryProvider(create: (context) => AuthInterceptor(secureStorage: context.read())),
          RepositoryProvider(
            create: (context) =>
                Dio(BaseOptions(baseUrl: baseUrl, validateStatus: (status) => true))
                  ..interceptors.add(context.read<AuthInterceptor>()),
          ),
          RepositoryProvider(create: (context) => ApiClient(interceptor: context.read())),
          RepositoryProvider(
            create: (context) => AuthRepository(client: context.read(), secureStorage: context.read()),
          ),
          RepositoryProvider(create: (context) => ForgotPasswordRepository(client: context.read())),
          RepositoryProvider(create: (context) => CategoriesRepository(client: context.read())),
          RepositoryProvider(create: (context) => ProductRepositories(client: context.read())),
          RepositoryProvider(create: (context) => UserRepositories(client: context.read())),
          RepositoryProvider(create: (context) => NotificationsRepositories(client: context.read())),
          RepositoryProvider(create: (context) => ReviewsRepositories(client: context.read())),
          RepositoryProvider(create: (context) => CartRepository(client: context.read()),),
          RepositoryProvider(create: (context) => CardsRepository(client: context.read())),
          RepositoryProvider(create: (context) => OrderRepository(client: context.read())),
          RepositoryProvider(create: (context) => AddressRepository(client: context.read())),

          // cubitlar
          BlocProvider(create: (context) => LikeCubit(userRepo: context.read())),
          BlocProvider(create: (context) => MyCartCubit(cartRepo: context.read())),
          BlocProvider(create: (context) => CardCubit(repo: context.read())),
          BlocProvider(create: (context) => OrderCubit(repository: context.read())),
          BlocProvider(create: (context) => AddressCubit(repository: context.read())),

        ],
        child: ChangeNotifierProvider(
          create: (context) => AppThemeViewModel(),
          builder: (context, child) => MaterialApp.router(
            theme: themes.lightTheme,
            darkTheme: themes.darkTheme,
            themeMode: context.watch<AppThemeViewModel>().mode,
            debugShowCheckedModeBanner: false,
            routerConfig: router,
          ),
        ),
      ),
    );
  }
}
