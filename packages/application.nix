{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    (thunar.override {
      thunarPlugins = [
        thunar-archive-plugin
      ];
    })
    file-roller
    tumbler
	xdg-user-dirs
    geany
    gearlever
    firefox
    vlc
    fastfetch
    localsend
    libreoffice-fresh
    hunspell
    hunspellDicts.en_US
	git
	wget
	curl
	nano
  	apparmor-utils
	apparmor-bin-utils
  ];
}
