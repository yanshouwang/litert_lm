import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'litert_lm_platform_interface.dart';

/// An implementation of [LitertLmPlatform] that uses method channels.
class MethodChannelLitertLm extends LitertLmPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('litert_lm');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
