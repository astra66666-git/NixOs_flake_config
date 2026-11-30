
{ config, pkgs, ... }:

{
  home.username = "tony";
  home.homeDirectory = "/home/tony";

  home.stateVersion = "25.05";

  # Git
  programs.git.enable = true;

  # Bash
  programs.bash = {
    enable = true;

    shellAliases = {
      btw = "echo i use nixos, btw";
    };
  };

  # GTK themes
  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # Cursor for GTK, Niri, Wayland and XWayland
  home.pointerCursor = {
    gtk.enable = true;
    x11.enable = true;

    package = pkgs.bibata-cursors;

    name = "Bibata-Modern-Ice";
    size = 24;
  };
}
