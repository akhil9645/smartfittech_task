// lib/ui/keypoint_detail_screen/keypoints_detail_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import '../../models/keypoints_entry.dart';

class KeypointsDetailScreen extends StatelessWidget {
  final KeypointsEntry entry;
  const KeypointsDetailScreen({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final pretty = JsonEncoder.withIndent('  ').convert(entry.keypoints);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black,
                      size: 24,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    'Keypoints',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 40), // Placeholder
                ],
              ),
            ),
            Expanded(
              child: Card(
                margin: const EdgeInsets.all(0.0),
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                color: Colors.black.withOpacity(0.9),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      pretty,
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
