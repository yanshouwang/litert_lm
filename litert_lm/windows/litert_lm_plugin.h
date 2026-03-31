#ifndef FLUTTER_PLUGIN_LITERT_LM_PLUGIN_H_
#define FLUTTER_PLUGIN_LITERT_LM_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace litert_lm {

class LitertLmPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  LitertLmPlugin();

  virtual ~LitertLmPlugin();

  // Disallow copy and assign.
  LitertLmPlugin(const LitertLmPlugin&) = delete;
  LitertLmPlugin& operator=(const LitertLmPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace litert_lm

#endif  // FLUTTER_PLUGIN_LITERT_LM_PLUGIN_H_
