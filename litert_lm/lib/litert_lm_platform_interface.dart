import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'litert_lm_method_channel.dart';

abstract class LitertLmPlatform extends PlatformInterface {
  /// Constructs a LitertLmPlatform.
  LitertLmPlatform() : super(token: _token);

  static final Object _token = Object();

  static LitertLmPlatform _instance = MethodChannelLitertLm();

  /// The default instance of [LitertLmPlatform] to use.
  ///
  /// Defaults to [MethodChannelLitertLm].
  static LitertLmPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [LitertLmPlatform] when
  /// they register themselves.
  static set instance(LitertLmPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
