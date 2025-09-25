import 'dart:convert';

class KeypointsEntry {
  final String id;
  final String imagePath; // local path or URL
  final Map<String, dynamic> keypoints;
  final DateTime timestamp;
  final bool synced;
  KeypointsEntry({
    required this.id,
    required this.imagePath,
    required this.keypoints,
    required this.timestamp,
    this.synced = false,
  });
  Map<String, dynamic> toMap() => {
    'id': id,
    'imagePath': imagePath,
    'keypoints': jsonEncode(keypoints),
    'timestamp': timestamp.toIso8601String(),
    'synced': synced ? 1 : 0,
  };
  factory KeypointsEntry.fromMap(Map<String, dynamic> m) => KeypointsEntry(
    id: m['id'] as String,
    imagePath: m['imagePath'] as String,
    keypoints: jsonDecode(m['keypoints'] as String) as Map<String, dynamic>,
    timestamp: DateTime.parse(m['timestamp'] as String),
    synced: (m['synced'] as int) == 1,
  );
}
