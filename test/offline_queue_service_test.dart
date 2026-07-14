import 'package:flutter_test/flutter_test.dart';
import 'package:hive_test/hive_test.dart';
import 'package:wecare/core/services/offline_queue_service.dart';

void main() {
  late OfflineQueueService queue;

  setUp(() async {
    await setUpTestHive();

    queue = OfflineQueueService();

    await queue.clear();
  });

  tearDown(() async {
    await tearDownTestHive();
  });

  test("Add location to queue", () async {
    await queue.addLocation({
      "nurseId": "nurse_001",
      "latitude": 19.10,
      "longitude": 72.85,
    });

    expect(await queue.pendingCount(), 1);
  });

  test("Remove first location", () async {
    await queue.addLocation({
      "nurseId": "nurse_001",
      "latitude": 19,
      "longitude": 72,
    });

    await queue.removeFirst();

    expect(await queue.pendingCount(), 0);
  });

  test("Clear queue", () async {
    await queue.addLocation({"nurseId": "1", "latitude": 1, "longitude": 1});

    await queue.addLocation({"nurseId": "2", "latitude": 2, "longitude": 2});

    await queue.clear();

    expect(await queue.pendingCount(), 0);
  });
}
