{ config, pkgs, inputs, ... }:

{
  imports = [
    inputs.zen-browser.homeModules.twilight

    ./programs/git.nix
    ./programs/ghostty.nix
    ./programs/zsh.nix
    ./programs/starship.nix
    ./programs/terminal-tools.nix
    ./programs/zed.nix
    ./programs/python.nix
    ./programs/direnv.nix
    ./programs/vim.nix
    ./programs/noctalia.nix
    ./programs/gh.nix
    ./programs/rust.nix
    ./programs/mystify.nix
  ];

  home.username = "dominik-btw";
  home.homeDirectory = "/home/dominik-btw";
  home.sessionPath = [ "$HOME/.local/bin" "$HOME/.laravel/bin"];

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    ghostty
    nautilus

    wl-clipboard
    grim
    slurp
    brightnessctl
    ddcutil
    playerctl

    spotify
    vesktop

    claude-code

    (writeShellScriptBin "pbcopy" ''
      exec ${wl-clipboard}/bin/wl-copy "$@"
    '')

    (writeShellScriptBin "pbpaste" ''
      exec ${wl-clipboard}/bin/wl-paste "$@"
    '')

    (pkgs.writeShellApplication {
      name = "ns";
      runtimeInputs = with pkgs; [
        fzf
        nix-search-tv
      ];
      text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
    })
  ];

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    package = pkgs.apple-cursor;
    name = "macOS";
    size = 24;
  };

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

  xdg.configFile."niri/config.kdl".source = ./config/niri/config.kdl;
  # For hot-reload during niri configuration - out of store symlink has to be made.
  # To do so - ucomment the line below and comment the line above.
  # xdg.configFile."niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-dots/home/config/niri/config.kdl";
  
  home.stateVersion = "26.05";
}
