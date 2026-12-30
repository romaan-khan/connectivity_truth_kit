import 'package:connectivity_truth_kit/connectivity_truth_kit.dart';
import 'package:test/test.dart';

void main() {
  test('classification', () {
    expect(classify(InterfaceStatus.none, true), ConnectivityTruth.offline);
    expect(
      classify(InterfaceStatus.wifi, false),
      ConnectivityTruth.captivePortal,
    );
    expect(classify(InterfaceStatus.wifi, true), ConnectivityTruth.online);
  });
  test('probe timeout and cache', () async {
    var calls = 0;
    final checker = ConnectivityTruthChecker(
      probe: () async {
        calls++;
        return true;
      },
    );
    expect(await checker.check(InterfaceStatus.wifi), ConnectivityTruth.online);
    expect(await checker.check(InterfaceStatus.wifi), ConnectivityTruth.online);
    expect(calls, 1);
  });
}
