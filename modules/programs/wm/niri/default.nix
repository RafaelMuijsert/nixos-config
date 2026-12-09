{
  den.aspects.wm.niri = {
    nixos = {
      programs.niri = {
        enable = true;
      };
    };
    homeManager.wayland.windowManager.niri = {
      enable = true;
      settings = {
        screenshot-path = "~/Pictures/Screenshots/%s.png";
        hotkey-overlay.skip-at-startup = true;
        prefer-no-csd = true;
      };
    };
  };
}
