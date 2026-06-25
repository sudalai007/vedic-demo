import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/bookings/presentation/pages/bookings_page.dart';
import '../../features/bookings/presentation/pages/booking_details_page.dart';
import '../../features/bookings/presentation/pages/ritual_verification_page.dart';
import '../../features/bookings/presentation/pages/ritual_completion_page.dart';
import '../../features/earnings/presentation/pages/earnings_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/subscription/presentation/pages/subscription_page.dart';
import 'dashboard_shell.dart';

/// AppRouter defines path-based GoRouter configurations with deep linking readiness and nested navigation.
class AppRouter {
  AppRouter._();

  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _bookingsNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _earningsNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      // Splash Route
      GoRoute(
        path: '/',
        name: 'splash',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const SplashPage(),
      ),
      
      // Bottom Navigation Stateful Shell Routes
      StatefulShellRoute.indexedStack(
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state, navigationShell) {
          return DashboardShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _homeNavigatorKey,
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _bookingsNavigatorKey,
            routes: [
              GoRoute(
                path: '/bookings',
                name: 'bookings',
                builder: (context, state) => const BookingsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _earningsNavigatorKey,
            routes: [
              GoRoute(
                path: '/earnings',
                name: 'earnings',
                builder: (context, state) => const EarningsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      
      // Secondary Pages (Directly accessible but outside the bottom tabs shell)
      GoRoute(
        path: '/booking/:id',
        name: 'bookingDetails',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return BookingDetailsPage(bookingId: id);
        },
      ),
      GoRoute(
        path: '/booking/:id/verify',
        name: 'ritualVerification',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return RitualVerificationPage(bookingId: id);
        },
      ),
      GoRoute(
        path: '/booking/:id/complete',
        name: 'ritualCompletion',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return RitualCompletionPage(bookingId: id);
        },
      ),
      GoRoute(
        path: '/subscription',
        name: 'subscription',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const SubscriptionPage(),
      ),
    ],
  );
}
