import 'network_info.dart';

/// Placeholder connectivity implementation.
///
/// TODO(network): integrate connectivity_plus or Supabase health checks.
class NetworkInfoImpl implements NetworkInfo {
  /// Creates the placeholder implementation.
  const NetworkInfoImpl();

  @override
  Future<bool> get isConnected async => true;
}
