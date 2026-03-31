import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'litert_lm_android_method_channel.dart';

abstract class LitertLmAndroidPlatform extends PlatformInterface {
  /// Constructs a LitertLmAndroidPlatform.
  LitertLmAndroidPlatform() : super(token: _token);

  static final Object _token = Object();

  static LitertLmAndroidPlatform _instance = MethodChannelLitertLmAndroid();

  /// The default instance of [LitertLmAndroidPlatform] to use.
  ///
  /// Defaults to [MethodChannelLitertLmAndroid].
  static LitertLmAndroidPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [LitertLmAndroidPlatform] when
  /// they register themselves.
  static set instance(LitertLmAndroidPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
