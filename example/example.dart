import 'package:connectivity_truth_kit/connectivity_truth_kit.dart';

Future<void> main() async {
  final checker = ConnectivityTruthChecker(probe: () async => true);
  await checker.check(InterfaceStatus.wifi);
}
