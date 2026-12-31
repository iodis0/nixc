{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./trim.nix
  ];

  # ── Packages ────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    firefox brightnessctl
    appimage-run bluetui
    git lutris arduino-ide
  ];

  # ── Input Method ────────────────────────────────────────
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-lotus ];
  };

  # ── Desktop ─────────────────────────────────────────────
  services.xserver = { 
    enable = true;
    displayManager.startx.enable = true;
    desktopManager.lxqt.enable = true;
  };
  security.pam.services.xscreensaver.enable = true;

  # ── User ────────────────────────────────────────────────
  users.users.iodis = {
    isNormalUser = true;
    extraGroups = [ "wheel" "video" "audio" "dialout" ];
  };
  services.getty.autologinUser = "iodis";

  # ── Hardware ────────────────────────────────────────────
  hardware.bluetooth.enable = true;
  systemd.services.bluetooth.wantedBy = lib.mkForce [ ];

  # ── Network ─────────────────────────────────────────────
  networking.wireless.iwd = { 
    enable = true;
    settings.General.EnableNetworkConfiguration = true;
  };
  networking.dhcpcd.enable = false;

  # ── Base ────────────────────────────────────────────────
  networking.hostName = "nixos";
  time.timeZone = "Asia/Ho_Chi_Minh";

  # ── Boot ────────────────────────────────────────────────
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 5;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  system.stateVersion = "26.11";
}
