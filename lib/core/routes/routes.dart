import 'package:flutter/src/widgets/router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';
import 'package:se7ety/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:se7ety/features/auth/presentation/page/login_screen.dart';
import 'package:se7ety/features/auth/presentation/page/register_screen.dart';
import 'package:se7ety/features/intro/onboarding/onboarding_screen.dart';
import 'package:se7ety/features/intro/splash/splash_screen.dart';
import 'package:se7ety/features/intro/welcome/welcome_screen.dart';

class Routes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main';
  static const String home = '/home';
  static const String details = '/details';
  static const String search = '/search';
  static const String forgetPassword = '/forgetPassword';
  static const String otp = '/otp';
  static const String creatPassword = '/creatPassword';
  static const String profile = '/profile';
  static const String wishlist = '/wishlist';
  static const String cart = '/cart';

  static RouterConfig<Object>? get routes => null;
}

class AppRouter {
  // config
  static final routes = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: Routes.login,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: LoginScreen(userType: state.extra as UserTypeEnum),
        ),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: RegisterScreen(userType: state.extra as UserTypeEnum),
        ),
      ),
      // GoRoute(
      //   path: Routes.forgetPassword,
      //   builder: (context, state) => const Forgetscreen(),
      // ),
      // GoRoute(
      //   path: Routes.otp,
      //   builder: (context, state) => const OtpScreen(),
      // ),
      // GoRoute(
      //   path: Routes.creatPassword,
      //   builder: (context, state) => const CreatPasswordScreen(),
      // ),
      // GoRoute(
      //   path: Routes.home,
      //   builder: (context, state) => const HomeScreen(),
      // ),
      // GoRoute(
      //   path: Routes.profile,
      //   builder: (context, state) => const ProfileScreen(),
      // ),
      // GoRoute(
      //   path: Routes.cart,
      //   builder: (context, state) => const CartScreen(),
      // ),
      // GoRoute(
      //   path: Routes.wishlist,
      //   builder: (context, state) => const WishlistScreen(),
      // ),
    ],
  );
}
