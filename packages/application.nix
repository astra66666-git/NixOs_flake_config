
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Browser
    firefox

    # Media
    mpv
    imv

    # Documents
    zathura

    # File archive
    file-roller

    # Wayland utilities
    wl-clipboard
    grim
    slurp

    # System utilities
    btop
    htop
    fastfetch
    jq
    ripgrep
    fd
    tree
  ];
}
