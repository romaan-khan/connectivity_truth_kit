# connectivity_truth_kit

[![pub package](https://img.shields.io/pub/v/connectivity_truth_kit.svg)](https://pub.dev/packages/connectivity_truth_kit) [![pub points](https://img.shields.io/pub/points/connectivity_truth_kit)](https://pub.dev/packages/connectivity_truth_kit/score) [![likes](https://img.shields.io/pub/likes/connectivity_truth_kit)](https://pub.dev/packages/connectivity_truth_kit)

**Real internet, or just captive-portal Wi-Fi?**

## Why

`connectivity_plus` says Wi-Fi is connected in every airport, hotel and café — while every request fails behind a login page. Apps show spinners instead of 'sign in to Wi-Fi', and retry queues fire into a void.

## Features

- Classifies `online` / `captivePortal` / `offline` / `unknown`
- Timed probe — a hanging network can't hang your check
- Result caching (default 10s) so you can call it freely
- Bring your own probe: your API health endpoint, a 204 check, anything
- Pure Dart, zero dependencies — pair with any interface-status plugin

## Installation

```yaml
dependencies:
  connectivity_truth_kit: ^0.1.1
```

```bash
flutter pub add connectivity_truth_kit
```

## Usage

```dart
import 'package:connectivity_truth_kit/connectivity_truth_kit.dart';

final checker = ConnectivityTruthChecker(
  // Lightweight request that only succeeds with real internet:
  probe: () async {
    final res = await http.head(Uri.parse('https://api.example.com/health'));
    return res.statusCode == 204;
  },
  timeout: const Duration(seconds: 4),
  cacheFor: const Duration(seconds: 10),
);

final truth = await checker.check(InterfaceStatus.wifi);
switch (truth) {
  case ConnectivityTruth.online:        syncNow();
  case ConnectivityTruth.captivePortal: showWifiSignInHint();
  case ConnectivityTruth.offline:       queueForLater();
  case ConnectivityTruth.unknown:       retryLater();
}
checker.invalidate(); // e.g. when interface changes
```

## API

| API | Description |
| --- | --- |
| `ConnectivityTruthChecker` | `probe`, `timeout` (4s), `cacheFor` (10s); `check(interface, force)`, `invalidate()` |
| `classify(interface, probeOk)` | Pure mapping to `ConnectivityTruth` |
| `InterfaceStatus` | `none`, `wifi`, `mobile`, `ethernet`, `other` — map from your plugin |
| `InternetProbe` | `Future<bool> Function()` typedef |

## How it works

Interface status alone is never trusted: with an interface up, a timed probe decides between online and captive portal; with no interface, the answer is offline without probing. Results are cached briefly to avoid probe storms, and probe errors/timeouts classify as captive portal rather than throwing into your UI.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/connectivity_truth_kit).

## License

MIT © Romaan Ahmad Khan
