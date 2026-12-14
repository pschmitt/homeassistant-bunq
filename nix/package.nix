{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/bunq/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "bunq";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: bunq";
    homepage = "https://github.com/pschmitt/homeassistant-bunq";
    changelog = "https://github.com/pschmitt/homeassistant-bunq/releases";
    platforms = lib.platforms.linux;
  };
}
