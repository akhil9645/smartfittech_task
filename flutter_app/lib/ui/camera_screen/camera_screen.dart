import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smartanfittech/utils/app_routes.dart';
import '../../controllers/camera_controller.dart';
import 'package:image_picker/image_picker.dart';

class CameraScreen extends StatelessWidget {
  CameraScreen({super.key});

  final CameraControllerX c = Get.put(CameraControllerX());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pose Analysis',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.history,
                      color: Colors.black,
                      size: 30,
                    ),
                    onPressed: () => Get.toNamed(AppRoutes.historyScreen),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Obx(() {
                if (c.isProcessing.value) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Colors.black),
                      SizedBox(height: 12),
                      Text(
                        'Processing...',
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  );
                }

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            onPressed: () =>
                                c.pickAndProcessImage(ImageSource.camera),
                            backgroundColor: Colors.white,
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Color(0xFF4A90E2),
                              size: 30,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Take Picture',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            onPressed: () =>
                                c.pickAndProcessImage(ImageSource.gallery),
                            backgroundColor: Colors.white,
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.photo_library,
                              color: Color(0xFF4A90E2),
                              size: 30,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Upload from Gallery',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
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
