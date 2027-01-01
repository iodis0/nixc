{ lib, pkgs, ... }:

{
  # ── Documentation ───────────────────────────────────────
  documentation.enable = false;
  documentation.doc.enable = false;
  documentation.info.enable = false;
  documentation.man.enable = false;
  documentation.nixos.enable = false;
  programs.less.lessopen = null;

  # ── Base ────────────────────────────────────────────────
  environment.defaultPackages = [ ];
  environment.stub-ld.enable = false;
  programs.command-not-found.enable = false;
  boot.enableContainers = false;
  systemd.coredump.enable = false;
  services.xserver.excludePackages = [ pkgs.xterm ];
  services.journald.settings.Journal.SystemMaxUse = "100M";

  # ── XDG ─────────────────────────────────────────────────
  xdg.autostart.enable = true;
  xdg.icons.enable = lib.mkForce false;
  xdg.mime.enable = lib.mkForce false;
  xdg.sounds.enable = lib.mkForce false;

  # ── Services ────────────────────────────────────────────
  services.speechd.enable = false;
  services.logrotate.enable = false;
  services.udisks2.enable = lib.mkForce false;

  # ── Nix ─────────────────────────────────────────────────
  nixpkgs.config.allowUnfree = true;
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
    persistent = true;
  };
}
