
{ config, pkgs, inputs, ... }:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  # boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";

  networking.firewall.allowedUDPPorts = [ 4242 ];
  networking.firewall.allowedTCPPorts = [ 7443 ];

  # Enable networking
  networking.networkmanager.enable = true;

  # Time zone
  time.timeZone = "Europe/Kyiv";

  # Internationalisation
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "uk_UA.UTF-8";
    LC_IDENTIFICATION = "uk_UA.UTF-8";
    LC_MEASUREMENT = "uk_UA.UTF-8";
    LC_MONETARY = "uk_UA.UTF-8";
    LC_NAME = "uk_UA.UTF-8";
    LC_NUMERIC = "uk_UA.UTF-8";
    LC_PAPER = "uk_UA.UTF-8";
    LC_TELEPHONE = "uk_UA.UTF-8";
    LC_TIME = "uk_UA.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # User account
  users.users."placek" = {
    isNormalUser = true;
    description = "placek";
    extraGroups = [ "networkmanager" "wheel" "video" ];
    packages = with pkgs; [ ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  services.flatpak.enable = true;
  hardware.enableAllFirmware = true;

  services.ratbagd.enable = true;

  # Allow Nix flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Support generic dynamically linked Linux binaries
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      xorg.libX11
      alsa-lib
      glib
      gtk3
      webkitgtk_4_1
      libsoup_3
      gdk-pixbuf
      stdenv.cc.cc
    ];
  };

  # Display server / Manager
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;

  # Millennium overlay and xwayland-satellite 0.8.1 fix
  nixpkgs.overlays = [
    inputs.millennium.overlays.default

    (final: prev: {
      xwayland-satellite =
        prev.xwayland-satellite.overrideAttrs (_old: rec {
          version = "0.8.1";

          src = prev.fetchFromGitHub {
            owner = "Supreeeme";
            repo = "xwayland-satellite";
            rev = "v0.8.1";
            hash = "sha256-BUE41HjLIGPjq3U8VXPjf8asH8GaMI7FYdgrIHKFMXA=";
          };

          cargoDeps = final.rustPlatform.fetchCargoVendor {
            inherit src;
            hash = "sha256-16L6gsvze+m7XCJlOA1lsPNELE3D364ef2FTdkh0rVY=";
          };
        });
    })
  ];

  # Packages installed in system profile
  environment.systemPackages = with pkgs; [
    git
    curl
    wget
    kitty
    wofi
    waybar
    micro
    kdePackages.dolphin
    kdePackages.breeze-icons
    fastfetch
    firefox
    awww
    obsidian
    rustc
    cargo
    rust-analyzer
    lua-language-server
    tree-sitter
    nodejs
    rustfmt
    neovim
    ripgrep
    fd
    fzf
    gcc
    gdb
    wl-clipboard
    telegram-desktop
    vesktop
    lact
    xwayland-satellite
    cmatrix
    file-roller
    p7zip
    unrar
    htop
    vlc
    tor-browser
    piper
    file
    gimp
    deadlock-mod-manager-cef
    heroic
    protontricks
    kdePackages.kdenlive
    helvum
    pavucontrol
    prismlauncher
    spotify
    unzip
  ];

  # Fonts
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      comic-mono
    ];

    fontconfig = {
      defaultFonts = {
        monospace = [ "Comic Mono" ];
        sansSerif = [ "Comic Mono" ];
        serif = [ "Comic Mono" ];
      };
    };
  };

  # Xwayland
  programs.xwayland.enable = true;

  # Steam with Millennium and GE-Proton
  programs.steam = {
    enable = true;
    package = pkgs.millennium-steam;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamescope.enable = true;

  # NVIDIA drivers
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = false;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # XP-PEN drivers
  hardware.opentabletdriver.enable = true;
  hardware.uinput.enable = true;
  boot.kernelModules = [ "uinput" ];

  # Xbox
  hardware.xone.enable = true;

  boot.kernelParams = [
    "nvidia.NVreg_RegistryDwords=RMClockBits=1"
  ];

  # LACT daemon
  services.lact.enable = true;

  # Sound
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # Window manager
  programs.niri.enable = true;

  security.polkit.enable = true;

  # XDG portal
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
  };

  # Version
  system.stateVersion = "26.05";
}
