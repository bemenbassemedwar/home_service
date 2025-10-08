import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/router/routes.dart';
import 'package:home_service/home/home_view.dart';
import 'package:home_service/intro/spalsh/splash.dart';
import 'package:home_service/login/login_view.dart';
import 'package:home_service/shared/widgets/screen_with_nav.dart';
import 'package:home_service/signup/signup_view.dart';

part 'router.g.dart';

// ------------------ Splash ------------------
@TypedGoRoute<SplashRoute>(
  path: AppRoutes.splash,
)
class SplashRoute extends GoRouteData with _$SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}

// ------------------ Login ------------------
@TypedGoRoute<LoginRoute>(
  path: AppRoutes.login,
)
class LoginRoute extends GoRouteData with _$LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LoginView();
}

// ------------------ Signup ------------------
@TypedGoRoute<SignupRoute>(
  path: AppRoutes.signup,
)
class SignupRoute extends GoRouteData with _$SignupRoute {
  const SignupRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SignupView();
}

// ------------------ Shell with Bottom Nav ------------------
@TypedShellRoute<ShellRoot>(
  routes: <TypedRoute<RouteData>>[
    TypedGoRoute<HomeRoute>(path: AppRoutes.home),
    TypedGoRoute<ProfileRoute>(path: AppRoutes.profile),
    TypedGoRoute<OrderRoute>(path: AppRoutes.order),
    TypedGoRoute<CityRoute>(path: AppRoutes.city),
  ],
)
class ShellRoot extends ShellRouteData {
  const ShellRoot();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget child) {
    return ScreenWithNav(child: child);
  }
}

// ------------------ Tab Routes ------------------
class HomeRoute extends GoRouteData with _$HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeView();
}

class ProfileRoute extends GoRouteData with _$ProfileRoute {
  const ProfileRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      Scaffold(appBar: AppBar(title: const Text('Profile')));
}

class OrderRoute extends GoRouteData with _$OrderRoute {
  const OrderRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      Scaffold(appBar: AppBar(title: const Text('Order')));
}

class CityRoute extends GoRouteData with _$CityRoute {
  const CityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      Scaffold(appBar: AppBar(title: const Text('City')));
}

// ------------------ App Router ------------------
final GoRouter appRouter = GoRouter(
  routes: $appRoutes,
);
