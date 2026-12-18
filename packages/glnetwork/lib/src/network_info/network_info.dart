/// Contract for connectivity checks.
abstract class NetworkInfo {
  /// Whether the device currently has network access.
  Future<bool> get isConnected;
}
