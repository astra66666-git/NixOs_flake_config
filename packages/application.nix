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
	geany
	gearlever
	firefox
	vlc
	wl-clipboard
	fastfetch
	localsend
	fish
	libreoffice-fresh
	hunspell
	hunspellDicts.en_US
	];
  ];
}
