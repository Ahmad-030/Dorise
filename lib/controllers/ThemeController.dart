import 'package:get/get.dart';

import '../Services/StorageService.dart';


class ThemeController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storage.isDarkMode;
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    _storage.setDarkMode(isDarkMode.value);
  }
}