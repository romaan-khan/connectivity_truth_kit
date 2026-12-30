/// Real-internet detection beyond "Wi-Fi is connected".
library;

import 'dart:async';

enum InterfaceStatus { none, wifi, mobile, ethernet, other }

enum ConnectivityTruth { offline, captivePortal, online, unknown }

/// Returns true when a lightweight request actually reaches the internet.
/// Implement with an HTTP HEAD/GET to your own endpoint or a 204 check.
typedef InternetProbe = Future<bool> Function();

ConnectivityTruth classify(InterfaceStatus interface, bool? probeSucceeded) {
  if (interface == InterfaceStatus.none) return ConnectivityTruth.offline;
  if (probeSucceeded == null) return ConnectivityTruth.unknown;
  return probeSucceeded
      ? ConnectivityTruth.online
      : ConnectivityTruth.captivePortal;
}

class ConnectivityTruthChecker {
  ConnectivityTruthChecker({
    required this.probe,
    this.timeout = const Duration(seconds: 4),
    this.cacheFor = const Duration(seconds: 10),
  });
  final InternetProbe probe;
  final Duration timeout;
  final Duration cacheFor;
  ConnectivityTruth? _cached;
  DateTime? _cachedAt;

  Future<ConnectivityTruth> check(
    InterfaceStatus interface, {
    bool force = false,
  }) async {
    if (interface == InterfaceStatus.none) return ConnectivityTruth.offline;
    if (!force &&
        _cached != null &&
        _cachedAt != null &&
        DateTime.now().difference(_cachedAt!) < cacheFor) return _cached!;
    bool ok;
    try {
      ok = await probe().timeout(timeout);
    } catch (_) {
      ok = false;
    }
    _cached = classify(interface, ok);
    _cachedAt = DateTime.now();
    return _cached!;
  }

  void invalidate() {
    _cached = null;
    _cachedAt = null;
  }
}
