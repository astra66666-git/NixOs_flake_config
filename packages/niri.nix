
{ pkgs, ... }:

{
  programs.niri.enable = true;

  # Wayland portals
  xdg.portal = {
    enable = true;

    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };

  environment.systemPackages = with pkgs; [
    # Application launcher
    fuzzel

    # Status bar
    waybar

    # Notifications
    mako

    # Terminal
    foot

    # XWayland
    xwayland-satellite

    # Screenshot
    grim
    slurp

    # Clipboard
    wl-clipboard
  ];

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };
}
