import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smartanfittech/services/api_services.dart';
import 'package:smartanfittech/services/db_services.dart';
import 'package:smartanfittech/services/logger_services.dart';
import 'package:smartanfittech/services/sync_services.dart';
import 'package:uuid/uuid.dart';
import '../models/keypoints_entry.dart';

class CameraControllerX extends GetxController {
  final ApiService apiService = ApiService(
    baseUrl: 'http://172.25.176.79:5000',
  );
  final DBService db = DBService();
  final LoggerService logger = LoggerService();
  final SyncService syncService = SyncService();
  final Uuid uuid = Uuid();
  var isProcessing = false.obs;
  Future<void> pickAndProcessImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 80);
    if (picked == null) return;
    final file = File(picked.path);
    isProcessing.value = true;
    try {
      final res = await apiService.processImage(file);
      final keypoints = res['keypoints'] ?? [];
      final id = uuid.v4();
      final entry = KeypointsEntry(
        id: id,
        imagePath: file.path,
        keypoints: {'raw': keypoints, 'meta': res['meta'] ?? {}},
        timestamp: DateTime.now(),
        synced: false,
      );
      await db.insertEntry(entry);
      await syncService.syncPending();
    } catch (e) {
      await logger.log('ERROR', 'processImage failed: $e');
    } finally {
      isProcessing.value = false;
    }
  }
}
