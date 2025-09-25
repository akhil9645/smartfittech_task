import 'package:get/get.dart';
import 'package:smartanfittech/services/db_services.dart';
import '../models/keypoints_entry.dart';

class HistoryControllerX extends GetxController {
  final DBService db = DBService();
  var entries = <KeypointsEntry>[].obs;
  var isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();
    fetch();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    entries.value = await db.getAllEntries();
    isLoading.value = false;
  }
}
