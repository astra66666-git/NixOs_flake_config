
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # C and C++
    gcc
    gnumake
    cmake
    pkg-config

    # JavaScript
    nodejs

    # Python
    python3

    # Rust
    rustc
    cargo

    # Go
    go

    # Nix development
    nixd
    nil
    nixfmt-rfc-style

    # Git
    git
    gh
  ];
}
