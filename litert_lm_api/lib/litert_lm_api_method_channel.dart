import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'litert_lm_api_platform_interface.dart';

/// An implementation of [LitertLmApiPlatform] that uses method channels.
class MethodChannelLitertLmApi extends LitertLmApiPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('litert_lm_api');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
