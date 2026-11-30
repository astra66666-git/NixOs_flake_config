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
	  git
	  wget
	  curl
	  nano
	  brightnessctl
    foot
    xwayland-satellite
    wl-clipboard
  	apparmor-utils
	  apparmor-bin-utils
  ];
}
