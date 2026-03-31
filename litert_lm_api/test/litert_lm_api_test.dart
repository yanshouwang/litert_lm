import 'package:flutter_test/flutter_test.dart';
import 'package:litert_lm_api/litert_lm_api.dart';
import 'package:litert_lm_api/litert_lm_api_platform_interface.dart';
import 'package:litert_lm_api/litert_lm_api_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockLitertLmApiPlatform
    with MockPlatformInterfaceMixin
    implements LitertLmApiPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final LitertLmApiPlatform initialPlatform = LitertLmApiPlatform.instance;

  test('$MethodChannelLitertLmApi is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelLitertLmApi>());
  });

  test('getPlatformVersion', () async {
    LitertLmApi litertLmApiPlugin = LitertLmApi();
    MockLitertLmApiPlatform fakePlatform = MockLitertLmApiPlatform();
    LitertLmApiPlatform.instance = fakePlatform;

    expect(await litertLmApiPlugin.getPlatformVersion(), '42');
  });
}
