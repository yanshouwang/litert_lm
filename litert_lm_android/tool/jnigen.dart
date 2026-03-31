import 'dart:io';

import 'package:jnigen/jnigen.dart';
import 'package:logging/logging.dart';

void main() async {
  final root = Platform.script.resolve('../');
  final config = Config(
    outputConfig: OutputConfig(
      dartConfig: DartCodeOutputConfig(
        path: root.resolve('lib/src/jni/'),
        structure: .packageStructure,
      ),
    ),
    classes: [
      'dev.zeekr.litert_lm_android.Backend',
      // 'com.google.ai.edge.litertlm.Conversation',
      // 'com.google.ai.edge.litertlm.ConversationConfig',
      // 'com.google.ai.edge.litertlm.Engine',
      // 'com.google.ai.edge.litertlm.EngineConfig',
      // 'com.google.ai.edge.litertlm.Message',
      // 'com.google.ai.edge.litertlm.MessageCallback',
      // 'com.google.ai.edge.litertlm.OpenApiTool',
      // 'com.google.ai.edge.litertlm.ToolKt',
      // 'com.google.ai.edge.litertlm.ToolProvider',
      // 'com.google.ai.edge.litertlm.ToolSet',
    ],
    sourcePath: [root.resolve('android/src/main/kotlin')],
    androidSdkConfig: AndroidSdkConfig(
      addGradleDeps: true,
      androidExample: 'example',
    ),
    nonNullAnnotations: ['android.annotation.NonNull'],
    nullableAnnotations: ['android.annotation.Nullable'],
    logLevel: Level.ALL,
  );
  await generateJniBindings(config);
}
