import 'package:flutter_test/flutter_test.dart';
import 'package:litert_lm/litert_lm.dart';
import 'package:litert_lm/litert_lm_platform_interface.dart';
import 'package:litert_lm/litert_lm_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockLitertLmPlatform
    with MockPlatformInterfaceMixin
    implements LitertLmPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final LitertLmPlatform initialPlatform = LitertLmPlatform.instance;

  test('$MethodChannelLitertLm is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelLitertLm>());
  });

  test('getPlatformVersion', () async {
    LitertLm litertLmPlugin = LitertLm();
    MockLitertLmPlatform fakePlatform = MockLitertLmPlatform();
    LitertLmPlatform.instance = fakePlatform;

    expect(await litertLmPlugin.getPlatformVersion(), '42');
  });
}
