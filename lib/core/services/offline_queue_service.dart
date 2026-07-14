import 'package:hive/hive.dart';

class OfflineQueueService {
  static const String boxName = "location_queue";

  Future<Box> _box() async {
    return await Hive.openBox(boxName);
  }

  Future<void> addLocation(Map<String, dynamic> location) async {
    final box = await _box();
    await box.add(location);
  }

  Future<List<Map<String, dynamic>>> getQueuedLocations() async {
    final box = await _box();

    return box.values.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  Future<void> removeFirst() async {
    final box = await _box();

    if (box.isNotEmpty) {
      await box.deleteAt(0);
    }
  }

  Future<void> clear() async {
    final box = await _box();
    await box.clear();
  }

  Future<int> pendingCount() async {
    final box = await _box();
    return box.length;
  }

  Future<void> flushQueue(
    Future<void> Function(Map<String, dynamic>) uploader,
  ) async {
    final box = await _box();

    while (box.isNotEmpty) {
      final item = Map<String, dynamic>.from(box.getAt(0));

      try {
        await uploader(item);
        await box.deleteAt(0);
      } catch (_) {
        /// Stop flushing if upload fails.
        break;
      }
    }
  }
}
