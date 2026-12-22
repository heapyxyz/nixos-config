{
  lib,
  pkgs,
  flake-dir,
  desktop,
  ...
}:

with lib.gvariant;

let
  # Nix attrset -> GVariant a{sv}
  mkDict =
    attrs: mkArray (lib.mapAttrsToList (key: value: mkDictionaryEntry key (mkVariant value)) attrs);

  mkPipeline =
    name: effects:
    mkDict {
      inherit name;
      effects = mkArray (map (effect: mkVariant (mkDict effect)) effects);
    };
in
{
  dconf = {
    enable = true;
    settings = {
      "org/gnome/desktop/app-folders" = {
        # override default folder list
        folder-children = mkEmptyArray type.string;
      };

      "org/gnome/desktop/background" = {
        color-shading-type = "solid";
        picture-options = "zoom";
        picture-uri = "file://${flake-dir}/modules/home/backgrounds/${desktop.background}";
        picture-uri-dark = "file://${flake-dir}/modules/home/backgrounds/${desktop.background}";
        primary-color = "#000000000000";
        secondary-color = "#000000000000";
      };

      "org/gnome/desktop/input-sources" = {
        current = mkUint32 0;
        show-all-sources = false;
        sources = [
          (mkTuple [
            "xkb"
            "pl"
          ])
        ];
        xkb-options = [ "terminate:ctrl_alt_bksp" ];
      };

      "org/gnome/desktop/interface" = {
        clock-format = "24h";
        clock-show-date = true;
        clock-show-seconds = true;
        color-scheme = "prefer-dark";
        cursor-blink = true;
        cursor-blink-time = mkUint32 1200;
        cursor-blink-timeout = mkUint32 10;
        cursor-size = mkUint32 24;
        cursor-theme = desktop.cursor-theme;
        document-font-name = "Adwaita Sans 11";
        enable-animations = true;
        font-antialiasing = "grayscale";
        font-name = "Adwaita Sans 11";
        gtk-enable-primary-paste = false;
        gtk-key-theme = "Default";
        gtk-theme = desktop.gtk-theme;
        gtk-timeout-initial = mkUint32 200;
        gtk-timeout-repeat = mkUint32 20;
        icon-theme = desktop.icon-theme;
        monospace-font-name = "JetBrainsMono Nerd Font 11";
        scaling-factor = mkUint32 0;
        text-scaling-factor = 1.0;
        show-battery-percentage = true;
      };

      "org/gnome/desktop/peripherals/mouse" = {
        accel-profile = "flat";
        double-click = mkUint32 540;
        drag-threshold = mkUint32 8;
        left-handed = false;
        middle-click-emulation = false;
        natural-scroll = false;
        speed = desktop.mouse-speed;
      };

      "org/gnome/desktop/peripherals/touchpad" = {
        click-method = "areas";
        speed = 0.022;
        two-finger-scrolling-enabled = true;
      };

      "org/gnome/desktop/privacy" = {
        disable-camera = true;
        disable-microphone = false;
        disable-sound-output = false;
        old-files-age = mkUint32 30;
        recent-files-max-age = mkUint32 7;
        remember-recent-files = true;
        remove-old-temp-files = true;
        remove-old-trash-files = true;
      };

      "org/gnome/desktop/screensaver" = {
        color-shading-type = "solid";
        picture-options = "zoom";
        picture-uri = "file://${flake-dir}/modules/home/backgrounds/${desktop.background}";
        primary-color = "#000000000000";
        secondary-color = "#000000000000";
      };

      "org/gnome/desktop/sound" = {
        event-sounds = false;
        input-feedback-sounds = false;
        theme-name = "adwaita";
      };

      "org/gnome/desktop/wm/preferences" = {
        action-double-click-titlebar = "toggle-maximize";
        action-middle-click-titlebar = "lower";
        action-right-click-titlebar = "menu";
        audible-bell = false;
        auto-raise = false;
        auto-raise-delay = mkUint32 500;
        button-layout = ":minimize,maximize,close";
        disable-workarounds = false;
        focus-mode = "click";
        focus-new-windows = "smart";
        mouse-button-modifier = "<Alt>";
        num-workspaces = mkUint32 4;
        raise-on-click = true;
        resize-with-right-button = true;
        titlebar-font = "JetBrainsMono Nerd Font Bold 10";
        titlebar-uses-system-font = false;
        visual-bell = false;
        visual-bell-type = "fullscreen-flash";
      };

      "org/gnome/settings-daemon/plugins/media-keys" = {
        screenshot = [ "<Super><Shift>s" ];
      };

      "org/gnome/mutter" = {
        overlay-key = "Super";
      };

      "org/gnome/shell" = {
        disable-user-extensions = false;
        enabled-extensions = map (n: pkgs.gnomeExtensions.${n}.extensionUuid) [
          "alphabetical-app-grid"
          "appindicator"
          "auto-accent-colour"
          "bluetooth-battery-meter"
          "blur-my-shell"
          "color-picker"
          "emoji-copy"
          "privacy-indicators-accent-color"
          "wireless-hid"
        ];
        favorite-apps = [
          "brave-origin.desktop"
          "steam.desktop"
          "equibop.desktop"
          "code.desktop"
          "org.gnome.Nautilus.desktop"
          "com.mitchellh.ghostty.desktop"
          "termius-app.desktop"
        ];
        app-picker-layout = mkEmptyArray type.string;
      };

      "org/gnome/shell/extensions/blur-my-shell" = {
        pipelines = mkArray [
          (mkDictionaryEntry "pipeline_default" (
            mkPipeline "Default" [
              {
                type = "dual_kawase_blur";
                id = "effect_000000000000";
                params = mkDict {
                  unscaled_radius = mkInt32 30;
                  brightness = 0.6;
                };
              }
            ]
          ))
          (mkDictionaryEntry "pipeline_liquid_glass" (
            mkPipeline "Liquid Glass" [
              {
                type = "luminosity";
                id = "effect_liquid_glass_luminosity";
                params = mkDict {
                  saturation_multiplicator = 1.1;
                };
              }
              {
                type = "refraction";
                id = "effect_liquid_glass_refraction";
                params = mkDict {
                  tint = mkInt32 0;
                  strength = mkInt32 1;
                  blur_radius = mkInt32 16;
                  edge_size = mkInt32 32;
                  rim_width = mkInt32 5;
                  reach = mkInt32 0;
                  falloff = 1.25;
                  refraction_style = mkInt32 0;
                  fresnel_angle = mkInt32 0;
                  fresnel_width = 1.5;
                  fresnel_two_sided = true;
                  backdrop_zoom = 1.05;
                };
              }
              {
                type = "noise";
                id = "effect_liquid_glass_noise";
                params = mkDict {
                  noise = 0.1;
                };
              }
            ]
          ))
        ];
        rounded-blur-notice-dismissed = true;
      };

      "org/gnome/shell/extensions/blur-my-shell/appfolder" = {
        blur-behind-folders = false;
        pipeline = "pipeline_liquid_glass";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/applications" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/coverflow-alt-tab" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
        pipeline = "pipeline_liquid_glass";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
        static-blur = false;
      };

      "org/gnome/shell/extensions/blur-my-shell/lockscreen" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/overview" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/panel" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
        static-blur = false;
      };

      "org/gnome/shell/extensions/blur-my-shell/popup" = {
        blur-behind-dialogs = false;
        override-corner-radii = true;
        screenshot-corner-radius = mkInt32 36;
        pipeline = "pipeline_liquid_glass";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/screenshot" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/extensions/blur-my-shell/window-list" = {
        pipeline = "pipeline_default";
        pipeline-auto-mode = false;
        pipeline-dark = "pipeline_default";
        pipeline-light = "pipeline_default";
      };

      "org/gnome/shell/keybindings" = {
        show-screenshot-ui = [ "<Shift><Super>s" ];
      };

      "org/gnome/desktop/wm/keybindings" = {
        switch-windows = [ "<Alt>Tab" ];
      };
    };
  };
}
