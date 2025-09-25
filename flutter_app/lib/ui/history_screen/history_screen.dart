// lib/ui/history_screen/history_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartanfittech/ui/keypoint_detail_screen/keypoints_detail_screen.dart';
import '../../controllers/history_controller.dart';

class HistoryScreen extends StatelessWidget {
  HistoryScreen({super.key});
  final HistoryControllerX c = Get.put(HistoryControllerX());

  @override
  Widget build(BuildContext context) {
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
                    onPressed: () => Get.back(),
                  ),
                  const Text(
                    'History',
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
              child: Obx(() {
                if (c.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.black),
                  );
                }
                if (c.entries.isEmpty) {
                  return const Center(
                    child: Text(
                      'No entries yet',
                      style: TextStyle(color: Colors.black, fontSize: 18),
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: c.fetch,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(8.0),
                    itemCount: c.entries.length,
                    itemBuilder: (_, i) {
                      final e = c.entries[i];
                      return Card(
                        elevation: 8,
                        margin: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        color: Colors.white.withOpacity(0.9),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              width: 60,
                              height: 60,
                              child: e.imagePath.startsWith('http')
                                  ? Image.network(
                                      e.imagePath,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.file(
                                      File(e.imagePath),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                          title: Text(
                            e.timestamp.toLocal().toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4A90E2),
                            ),
                          ),
                          subtitle: Text(
                            e.synced ? 'Synced' : 'Pending',
                            style: TextStyle(
                              color: e.synced ? Colors.green : Colors.orange,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.chevron_right,
                              color: Colors.orange,
                              size: 30,
                            ),
                            onPressed: () =>
                                Get.to(() => KeypointsDetailScreen(entry: e)),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
