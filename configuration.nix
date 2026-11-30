
{ config, lib, pkgs, ... }:

{
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Hostname
  networking.hostName = "nixos-astra";

  # Networking
  networking.networkmanager.enable = true;

  # Firewall
  networking.nftables.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 53317 ];
    allowedUDPPorts = [ 53317 ];
  };

  # Nix flakes
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # GVFS and removable storage
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # AMD graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # AMD CPU microcode
  hardware.cpu.amd.updateMicrocode = true;

  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Power management
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.pulseaudio.enable = false;

  # Timezone
  time.timeZone = "Asia/Kolkata";

  # Greetd login manager
  services.greetd = {
    enable = true;

    settings.default_session = {
      command =
        "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd niri-session";

      user = "greeter";
    };
  };

  # Polkit
  security.polkit.enable = true;

  # User
  users.users.astra = {
    isNormalUser = true;

    extraGroups = [
      "wheel"
      "networkmanager"
      "video"
      "audio"
    ];
  };

  # AppArmor
  security.apparmor.enable = true;

  # AppImage support
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Fonts
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    fira-code
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
  ];

  # HP printer support
  services.printing = {
    enable = true;
    drivers = [
      pkgs.hplipWithPlugin
    ];
  };

  # Preserve your actual installation state version
  system.stateVersion = "26.05";
}
