{ pkgs, ... }:
{
  programs.niri.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };
  environment.systemPackages = with pkgs; [
    foot
    xwayland-satellite
    wl-clipboard
    brightnessctl
  ];
}
