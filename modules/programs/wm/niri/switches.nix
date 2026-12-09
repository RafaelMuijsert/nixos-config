{
  den.aspects.wm.niri.homeManager = {
    wayland.windowManager.niri.settings.switch-events = {
      lid-close.spawn = [
        "noctalia"
        "msg"
        "session"
        "lock"
      ];
    };
  };
}
