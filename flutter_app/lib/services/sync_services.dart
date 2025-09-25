import 'dart:io';
import 'package:smartanfittech/services/db_services.dart';
import 'package:smartanfittech/services/firebase_services.dart';
import 'package:smartanfittech/services/logger_services.dart';

class SyncService {
  final FirebaseService _fb = FirebaseService();
  final DBService _db = DBService();
  final LoggerService _logger = LoggerService();
  Future<void> syncPending() async {
    final entries = await _db.getAllEntries();
    for (final e in entries.where((x) => !x.synced)) {
      try {
        String imageUrl = e.imagePath;
        if (File(e.imagePath).existsSync()) {
          imageUrl = await _fb.uploadImageFile(File(e.imagePath), e.id);
        }
        final payload = {
          'id': e.id,
          'timestamp': e.timestamp.toIso8601String(),
          'keypoints': e.keypoints,
          'image_url': imageUrl,
        };
        await _fb.uploadEntry(e.id, payload);
        await _db.updateEntrySync(e.id, true, imageUrl);
      } catch (err) {
        await _logger.log('ERROR', 'Failed to sync ${e.id}: $err');
      }
    }
  }
}
