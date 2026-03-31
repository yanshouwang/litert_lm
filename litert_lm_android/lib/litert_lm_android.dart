
import 'litert_lm_android_platform_interface.dart';

class LitertLmAndroid {
  Future<String?> getPlatformVersion() {
    return LitertLmAndroidPlatform.instance.getPlatformVersion();
  }
}
