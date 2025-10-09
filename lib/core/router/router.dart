import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:store_app_flutter/core/router/routers.dart';
import '../../data/models/cart/cart_model.dart';
import '../../data/repositories/cart_repository.dart';
import '../../features/account/pages/account_page.dart';
import '../../features/account/pages/details_page.dart';
import '../../features/account/pages/faqs_page.dart';
import '../../features/account/pages/help_page.dart';
import '../../features/account/pages/notifications_detail_page.dart';
import '../../features/account/pages/orders_page.dart';
import '../../features/account/pages/payment_page.dart';
import '../../features/address/managers/address_cubit.dart';
import '../../features/address/pages/add_address_page.dart';
import '../../features/address/pages/address_page.dart';
import '../../features/card/managers/card_cubit.dart';
import '../../features/card/pages/new_card_page.dart';
import '../../features/cart/pages/cart_page.dart';
import '../../features/checkout/pages/checkout_page.dart';
import '../../features/common/managers/cart_cubit.dart';
import '../../features/forgot_password/managers/forgot_password_cubit.dart';
import '../../features/forgot_password/pages/enter_digit_code.dart';
import '../../features/forgot_password/pages/forgot_password_page.dart';
import '../../features/forgot_password/pages/reset_password_page.dart';
import '../../features/home/managers/home_cubit.dart';
import '../../features/home/pages/home_page.dart';
import '../../features/login_and_sign_up/managers/login_cubit.dart';
import '../../features/login_and_sign_up/managers/sign_up_cubit.dart';
import '../../features/login_and_sign_up/pages/login_page.dart';
import '../../features/login_and_sign_up/pages/sign_up_page.dart';
import '../../features/notifications/pages/notifications_page.dart';
import '../../features/onboarding/pages/onboarding_page.dart';
import '../../features/onboarding/pages/splash_page.dart';
import '../../features/product_detail/managers/product_detail_cubit.dart';
import '../../features/product_detail/pages/product_detail_page.dart';
import '../../features/saved/managers/saved_cubit.dart';
import '../../features/saved/pages/saved_page.dart';

final router = GoRouter(
  initialLocation: Routers.address,

  routes: <RouteBase>[
    GoRoute(
      path: Routers.splash,
      builder: (context, state) => SplashPage(),
    ),
    GoRoute(
      path: Routers.onboarding,
      builder: (context, state) => OnboardingPage(),
    ),
    GoRoute(
      path: Routers.signUp,
      builder: (context, state) => BlocProvider(
        create: (context) => SignUpCubit(signRepo: context.read()),
        child: SignUpPage(),
      ),
    ),
    GoRoute(
      path: Routers.login,
      builder: (context, state) => BlocProvider(
        create: (context) => LoginCubit(loginRepo: context.read()),
        child: LoginPage(),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) => BlocProvider(
        create: (context) => ForgotPasswordCubit(forgotRepo: context.read()),
        child: child,
      ),
      routes: [
        GoRoute(
          path: Routers.forgotPassword,
          builder: (context, state) => ForgotPasswordPage(),
        ),
        GoRoute(
          path: Routers.enterDigitCode,
          builder: (context, state) => EnterDigitCode(),
        ),
        GoRoute(
          path: Routers.resetPassword,
          builder: (context, state) => ResetPasswordPage(),
        ),
      ],
    ),
    GoRoute(
      path: Routers.home,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final categoryId = extra?["categoryId"] ?? -1;
        return BlocProvider(
          create: (context) => HomeCubit(categoriesRep: context.read(), productRepo: context.read()),
          child: HomePage(categoryId: categoryId),
        );
      },
    ),
    GoRoute(
      path: Routers.saved,
      builder: (context, state) => BlocProvider(
        create: (context) => SavedCubit(savedProductRepo: context.read()),
        child: SavedPage(),
      ),
    ),
    GoRoute(
      path: Routers.account,
      builder: (context, state) =>  AccountPage(),
    ),
    GoRoute(
      path: Routers.cart,
      builder: (context, state) => BlocProvider(
        create: (context) => MyCartCubit(cartRepo: context.read<CartRepository>())..fetchCartItems(),
        child: const CartPage(),
      ),
    ),
    GoRoute(
      path: Routers.notifications,
      builder: (context, state) => NotificationsPage(index: (state.extra as Map)["index"]),
    ),
    GoRoute(
      path: Routers.productDetail,
      name: Routers.productDetail,
      builder: (context, state) {
        final id = (state.extra as Map)["id"];
        return BlocProvider(
          create: (context)=> ProductDetailCubit(productRepo: context.read(), id: id, reviewsRepo: context.read()),
          child: ProductDetailPage(),
        );
      },
    ),
    GoRoute(
      path: Routers.orders,
      builder: (context, state) =>  OrdersPage(),
    ),

    GoRoute(
      path: Routers.details,
      builder: (context, state) =>  DetailsPage(),
    ),
    GoRoute(
      path: Routers.address,
      builder: (context, state) => BlocProvider(
        create: (context) => AddressCubit(repository: context.read())..fetchAddresses(),
        child: const AddressPage(),
      ),
    ),
    GoRoute(
      path: Routers.addAddress,
      builder: (context, state) => BlocProvider(
        create: (context) => AddressCubit(repository: context.read()),
        child: const AddAddressPage(),
      ),
    ),
    GoRoute(
      path: Routers.payment,
      builder: (context, state) => BlocProvider(
        create: (context) => CardCubit(repo: context.read())..fetchCards(),
        child: const PaymentPage(),
      ),
    ),
    GoRoute(
      path: Routers.checkout,
      name: Routers.checkout,
      builder: (context, state) {
        final cart = state.extra as CartModel;
        return CheckoutPage(cart: cart);
      },
    ),
    GoRoute(
      path: Routers.card,
      builder: (context, state) => BlocProvider(
        create: (context) => CardCubit(repo: context.read()),
        child: const NewCardPage(),
      ),
    ),

    GoRoute(
      path: Routers.notificationsDetail,
      builder: (context, state) => const NotificationsPageDetail(),
    ),
    GoRoute(
      path: Routers.faqs,
      builder: (context, state) =>  FAQsPage(),
    ),
    GoRoute(
      path: Routers.help,
      builder: (context, state) => const HelpPage(),
    ),
  ],
);
