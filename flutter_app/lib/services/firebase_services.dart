import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = Uuid();
  Future<String> uploadImageFile(File imageFile, String entryId) async {
    final ext = imageFile.path.split('.').last;
    final ref = _storage.ref().child('images/$entryId.$ext');
    final task = await ref.putFile(imageFile);
    final url = await task.ref.getDownloadURL();
    return url;
  }

  Future<void> uploadEntry(String entryId, Map<String, dynamic> payload) async {
    await _firestore
        .collection('keypoints')
        .doc(entryId)
        .set(payload, SetOptions(merge: true));
  }

  Future<void> logErrorToCloud(String level, String message) async {
    final id = _uuid.v4();
    await _firestore.collection('logs').doc(id).set({
      'timestamp': DateTime.now().toIso8601String(),
      'level': level,
      'message': message,
    });
  }
}
