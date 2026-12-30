# connectivity_truth_kit

Tell real internet from captive-portal Wi-Fi in Dart and Flutter with timed probes, caching, and clear connectivity classification.

## Install

```yaml
dependencies:
  connectivity_truth_kit: ^0.1.0
```

## Usage

```dart
final checker = ConnectivityTruthChecker(probe: () => httpHead204());
final truth = await checker.check(InterfaceStatus.wifi); // online / captivePortal / offline
```

## License

MIT © Romaan Ahmad Khan
