import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'litert_lm_api_method_channel.dart';

abstract class LitertLmApiPlatform extends PlatformInterface {
  /// Constructs a LitertLmApiPlatform.
  LitertLmApiPlatform() : super(token: _token);

  static final Object _token = Object();

  static LitertLmApiPlatform _instance = MethodChannelLitertLmApi();

  /// The default instance of [LitertLmApiPlatform] to use.
  ///
  /// Defaults to [MethodChannelLitertLmApi].
  static LitertLmApiPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [LitertLmApiPlatform] when
  /// they register themselves.
  static set instance(LitertLmApiPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
