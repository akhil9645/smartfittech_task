import 'package:get/get.dart';
import 'package:smartanfittech/ui/camera_screen/camera_screen.dart';
import 'package:smartanfittech/ui/history_screen/history_screen.dart';

class AppRoutes {
  static const historyScreen = '/historyScreen';
  static const cameraScreen = '/';
}

List<GetPage> getpages = [
  GetPage(
    name: AppRoutes.historyScreen,
    page: () => HistoryScreen(),
    transition: Transition.cupertino,
    transitionDuration: Duration(seconds: 1),
  ),
  GetPage(
    name: AppRoutes.cameraScreen,
    page: () => CameraScreen(),
    transition: Transition.cupertino,
    transitionDuration: Duration(seconds: 1),
  ),
];
