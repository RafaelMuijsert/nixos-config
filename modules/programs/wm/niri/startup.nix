{
  den.aspects.wm.niri.homeManager = { pkgs, ... }: {
    wayland.windowManager.niri.settings._children = [
      { spawn-at-startup._args = [ "noctalia" ]; }
      # { spawn-at-startup._args = [ "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1" ]; }
      { spawn-at-startup._args = [ "${pkgs.signal-desktop}/bin/signal-desktop" ]; }
    ];
  };
}
