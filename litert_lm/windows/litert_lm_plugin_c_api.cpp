#include "include/litert_lm/litert_lm_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "litert_lm_plugin.h"

void LitertLmPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  litert_lm::LitertLmPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
