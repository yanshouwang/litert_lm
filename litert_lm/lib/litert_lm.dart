
import 'litert_lm_platform_interface.dart';

class LitertLm {
  Future<String?> getPlatformVersion() {
    return LitertLmPlatform.instance.getPlatformVersion();
  }
}
