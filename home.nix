{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{

  imports = [
    ./hyprland.nix
    inputs.luciole.homeModules.default
    ./fonts.nix
  ];

  home.packages = with pkgs; [
    zsh
    vim
    wget
    sbctl
    git
    btop
    wootility
    osu-lazer-bin
    wireguard-tools
    proton-vpn
    yt-dlp
    grim
    slurp
    wl-clipboard
    jetbrains.pycharm
    jetbrains.rust-rover
    mpv
    prismlauncher
    qbittorrent
    deadlock-mod-manager-cef
    (callPackage ./discord-phoenix.nix {})
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

    fonts.fontconfig.enable = true;

    programs = {
    ghostty.enable = true;
    home-manager.enable = true;
    fastfetch.enable = true;
    rofi.enable = true;
    noctalia = {
      enable = true;
    };
    git = {
      enable = true;
      settings.user = {
        name = "retosuzu";
        email = "callie@retosuzu.org";
      };
    };
    zsh = {
      enable = true;
      oh-my-zsh = {
        enable = true;
        plugins = [
          "git"
          "z"
        ];
        theme = "fishy";
      };
    };
    thunderbird = {
      enable = true;
      profiles = {
        default = {
          isDefault = true;
          settings = {
            "general.useragent.override" = "";
          };
        };
      };
    };
    vesktop = {
      enable = true;
      vencord.useSystem = false;
    };
    vscode = {
      enable = true;
      profiles.default.extensions = with pkgs.vscode-extensions; [
        enkia.tokyo-night
      ];
    };
    luciole = {
      enable = true;
      settings = {
          browser = {
            view_mode = "list";
            list_icon_size = 32;
            show_hidden = true;
            show_preview = true;
            sort_by = "modified";
          };
        };
      };
  };
  home.stateVersion = "26.05";
}
