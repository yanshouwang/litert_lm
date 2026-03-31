//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <litert_lm/litert_lm_plugin.h>

void fl_register_plugins(FlPluginRegistry* registry) {
  g_autoptr(FlPluginRegistrar) litert_lm_registrar =
      fl_plugin_registry_get_registrar_for_plugin(registry, "LitertLmPlugin");
  litert_lm_plugin_register_with_registrar(litert_lm_registrar);
}
