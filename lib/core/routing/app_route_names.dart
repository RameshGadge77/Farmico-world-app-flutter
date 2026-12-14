/// Routes pushed on top of the shell (no bottom tabs).
///
/// The bottom-tab screens themselves are not stringly-typed route paths —
/// see `LandingDestination` in `features/landing/domain/landing_destination.dart`.
abstract final class AppRoutes {
  static const account = '/account';
  static const login = '/login';
  static const otp = '/otp';
}
