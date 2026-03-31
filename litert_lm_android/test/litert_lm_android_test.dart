import 'package:flutter_test/flutter_test.dart';
import 'package:litert_lm_android/litert_lm_android.dart';
import 'package:litert_lm_android/litert_lm_android_platform_interface.dart';
import 'package:litert_lm_android/litert_lm_android_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockLitertLmAndroidPlatform
    with MockPlatformInterfaceMixin
    implements LitertLmAndroidPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final LitertLmAndroidPlatform initialPlatform = LitertLmAndroidPlatform.instance;

  test('$MethodChannelLitertLmAndroid is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelLitertLmAndroid>());
  });

  test('getPlatformVersion', () async {
    LitertLmAndroid litertLmAndroidPlugin = LitertLmAndroid();
    MockLitertLmAndroidPlatform fakePlatform = MockLitertLmAndroidPlatform();
    LitertLmAndroidPlatform.instance = fakePlatform;

    expect(await litertLmAndroidPlugin.getPlatformVersion(), '42');
  });
}
