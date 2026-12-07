import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/auth/choose_role_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/reset_password_screen.dart';
import '../screens/auth/verify_phone_screen.dart';
import '../screens/earnings/earnings_screen.dart';
import '../screens/earnings/ledger_screen.dart';
import '../screens/earnings/offline_sync_screen.dart';
import '../screens/earnings/subscription_screen.dart';
import '../screens/earnings/transaction_details_screen.dart';
import '../screens/earnings/wallet_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/insights/analytics_screen.dart';
import '../screens/insights/notifications_screen.dart';
import '../screens/insights/safety_alert_screen.dart';
import '../screens/insights/safety_check_screen.dart';
import '../screens/orders/create_order_screen.dart';
import '../screens/orders/order_details_screen.dart';
import '../screens/orders/orders_list_screen.dart';
import '../screens/orders/pick_location_screen.dart';
import '../screens/profile/account_profile_screen.dart';
import '../screens/profile/help_support_screen.dart';
import '../screens/profile/personal_profile_screen.dart';
import '../screens/profile/settings_screen.dart';
import '../screens/profile/support_tickets_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/trip/confirm_delivery_screen.dart';
import '../screens/trip/live_trip_screen.dart';
import '../screens/trip/route_plan_screen.dart';
import '../widgets/main_shell.dart';

/// Custom slide + fade transition (no default Flutter transition).
CustomTransitionPage<Object?> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<Object?>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 450),
    reverseTransitionDuration: const Duration(milliseconds: 350),
    transitionsBuilder: (context, animation, secondary, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0.08, 0), end: Offset.zero).animate(curved),
          child: child,
        ),
      );
    },
  );
}

GoRoute _r(String path, Widget Function(GoRouterState s) b) =>
    GoRoute(path: path, pageBuilder: (c, s) => _page(s, b(s)));

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Full-screen flows (no bottom nav).
    _r('/', (s) => const SplashScreen()),
    _r('/login', (s) => const LoginScreen()),
    _r('/choose-role', (s) => const ChooseRoleScreen()),
    _r('/reset-password', (s) => const ResetPasswordScreen()),
    _r('/register', (s) => const RegisterScreen()),
    _r('/verify', (s) => const VerifyPhoneScreen()),
    _r('/safety-check', (s) => const SafetyCheckScreen()),

    // Personal Driver app (bottom nav).
    ShellRoute(
      builder: (context, state, child) => MainShell(location: state.uri.path, child: child),
      routes: [
        _r('/home', (s) => const HomeScreen()),
        _r('/orders', (s) => const OrdersListScreen()),
        _r('/orders/new', (s) => const CreateOrderScreen()),
        _r('/orders/:id', (s) => OrderDetailsScreen(id: s.pathParameters['id']!)),
        _r('/pick-location', (s) => const PickLocationScreen()),
        _r('/route-plan', (s) => const RoutePlanScreen()),
        _r('/live-trip', (s) => const LiveTripScreen()),
        _r('/confirm-delivery', (s) => ConfirmDeliveryScreen(orderId: s.extra as String?)),
        _r('/offline', (s) => const OfflineSyncScreen()),
        _r('/subscription', (s) => const SubscriptionScreen()),
        _r('/wallet', (s) => const WalletScreen()),
        _r('/ledger', (s) => const LedgerScreen()),
        _r('/transaction/:id', (s) => TransactionDetailsScreen(id: s.pathParameters['id']!)),
        _r('/earnings', (s) => const EarningsScreen()),
        _r('/analytics', (s) => const AnalyticsScreen()),
        _r('/notifications', (s) => const NotificationsScreen()),
        _r('/safety-alert', (s) => const SafetyAlertScreen()),
        _r('/profile', (s) => const AccountProfileScreen()),
        _r('/personal-profile', (s) => const PersonalProfileScreen()),
        _r('/settings', (s) => const SettingsScreen()),
        _r('/help', (s) => const HelpSupportScreen()),
        _r('/tickets', (s) => const SupportTicketsScreen()),
      ],
    ),
  ],
);
