import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'litert_lm_android_platform_interface.dart';

/// An implementation of [LitertLmAndroidPlatform] that uses method channels.
class MethodChannelLitertLmAndroid extends LitertLmAndroidPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('litert_lm_android');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
