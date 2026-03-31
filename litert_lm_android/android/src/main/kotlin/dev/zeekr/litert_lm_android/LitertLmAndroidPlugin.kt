package dev.zeekr.litert_lm_android

import com.google.ai.edge.litertlm.Backend
import com.google.ai.edge.litertlm.ConversationConfig
import com.google.ai.edge.litertlm.Engine
import com.google.ai.edge.litertlm.EngineConfig
import com.google.ai.edge.litertlm.Message
import com.google.ai.edge.litertlm.MessageCallback
import com.google.ai.edge.litertlm.OpenApiTool
import com.google.ai.edge.litertlm.ToolSet
import com.google.ai.edge.litertlm.tool
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** LitertLmAndroidPlugin */
class LitertLmAndroidPlugin : FlutterPlugin, MethodCallHandler {
    // The MethodChannel that will the communication between Flutter and native Android
    //
    // This local reference serves to register the plugin with the Flutter Engine and unregister it
    // when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "litert_lm_android")
        channel.setMethodCallHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall, result: Result
    ) {
        val engineConfig = EngineConfig(
            modelPath = "",
            backend = Backend.CPU(),
            visionBackend = Backend.GPU(),
            audioBackend = Backend.NPU(),
            maxNumTokens = null,
            cacheDir = null
        )
        val engine = Engine(engineConfig)
        engine.initialize()
        val conversationConfig = ConversationConfig(
            systemInstruction = null,
            initialMessages = listOf(),
            tools = listOf(
            ),
            samplerConfig = null,
            automaticToolCalling = true
        )
        val conversation = engine.createConversation(conversationConfig)
        conversation.sendMessage("")
        conversation.sendMessageAsync("", object : MessageCallback {
            override fun onMessage(message: Message) {
                TODO("Not yet implemented")
            }

            override fun onDone() {
                TODO("Not yet implemented")
            }

            override fun onError(throwable: Throwable) {
                TODO("Not yet implemented")
            }
        })
        conversation.close()
        engine.close()
        if (call.method == "getPlatformVersion") {
            result.success("Android ${android.os.Build.VERSION.RELEASE}")
        } else {
            result.notImplemented()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }
}
