{
  den.aspects.wm.niri.homeManager = { pkgs, ... }: {
    wayland.windowManager.niri.settings.binds = {
      # Spawning programs
      "Alt+Space".spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "launcher"
      ];
      "Mod+I".spawn = "${pkgs.firefox}/bin/firefox";
      "Mod+Return".spawn = "${pkgs.kitty}/bin/kitty";

      # Navigation
      "Mod+H".focus-column-left = [ ];
      "Mod+J".focus-window-or-workspace-down = [ ];
      "Mod+K".focus-window-or-workspace-up = [ ];
      "Mod+L".focus-column-right = [ ];

      "Mod+Shift+R".switch-preset-window-height = [ ];
      "Mod+R".switch-preset-column-width = [ ];

      "Mod+Shift+H".move-column-left = [ ];
      "Mod+Shift+J".move-window-down-or-to-workspace-down = [ ];
      "Mod+Shift+K".move-window-up-or-to-workspace-up = [ ];
      "Mod+Shift+L".move-column-right = [ ];

      "Mod+Shift+Q".close-window = [ ];
      "Mod+F".maximize-column = [ ];
      "Mod+Shift+F".fullscreen-window = [ ];

      "Mod+Comma".consume-window-into-column = [ ];
      "Mod+Period".expel-window-from-column = [ ];

      "Mod+O" = {
        toggle-overview = [ ];
        _props.repeat = false;
      };

      # System controls
      "Print".screenshot = [ ];
      "XF86AudioRaiseVolume".spawn = [
        "noctalia"
        "msg"
        "volume-up"
      ];
      "XF86AudioLowerVolume".spawn = [
        "noctalia"
        "msg"
        "volume-down"
      ];
      "XF86AudioMute".spawn = [
        "noctalia"
        "msg"
        "volume-mute"
      ];
      "XF86AudioMicMute".spawn = [
        "noctalia"
        "msg"
        "mic-mute"
      ];
      "XF86MonBrightnessUp".spawn = [
        "noctalia"
        "msg"
        "brightness-up"
      ];
      "XF86MonBrightnessDown".spawn = [
        "noctalia"
        "msg"
        "brightness-down"
      ];
      "XF86Display".spawn-sh = "pkill wl-mirror || ${pkgs.wl-mirror}/bin/wl-present mirror eDP-1 -F";
      "Mod+V".spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "clipboard"
      ];
      "Mod+E".spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "launcher"
        "/emo"
      ];
      "Mod+C".spawn = [
        "noctalia"
        "msg"
        "panel-toggle"
        "control-center"
      ];

      "Mod+T".spawn = [
        "${pkgs.kitty}/bin/kitty"
        "hx"
        "~/Documents/Personal/Notes/todo.txt"
      ];
      "Mod+Shift+T".spawn = [
        "${pkgs.kitty}/bin/kitty"
        "hx"
        "~/Documents/Personal/Notes/backlog.txt"
      ];
      "Mod+W".spawn = [
        "${pkgs.kitty}/bin/kitty"
        "hx"
        "~/Documents/Personal/Notes/weekly.txt"
      ];

      # Exit Niri
      "Mod+Shift+E".quit = { };
    };
  };
}
