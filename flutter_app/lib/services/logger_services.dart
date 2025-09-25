import 'package:logger/logger.dart';
import 'package:smartanfittech/services/db_services.dart';
import 'package:smartanfittech/services/firebase_services.dart';
import 'package:uuid/uuid.dart';

class LoggerService {
  final Logger _logger = Logger();
  final DBService _db = DBService();
  final FirebaseService _fb = FirebaseService();
  final Uuid _uuid = Uuid();
  Future<void> log(String level, String msg) async {
    _logger.i('[$level] $msg');
    final id = _uuid.v4();
    final ts = DateTime.now().toIso8601String();
    try {
      await _db.insertLog(id, ts, level, msg);
    } catch (_) {
      // swallow DB errors
    }
    try {
      await _fb.logErrorToCloud(level, msg);
    } catch (_) {
      // cloud log is best-effort
    }
  }
}
