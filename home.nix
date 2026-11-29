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
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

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
              colors = {
      primary = "#f7e9a8";
      on_primary = "#302c1e";
      primary_container = "#585552";
      on_primary_container = "#f7e9a8";
      secondary = "#b3b8ed";
      on_secondary = "#252740";
      secondary_container = "#444667";
      on_secondary_container = "#b3b8ed";
      tertiary = "#a0ddc0";
      on_tertiary = "#1d3029";
      tertiary_container = "#3e5159";
      on_tertiary_container = "#a0ddc0";
      error = "#ed8296";
      on_error = "#3b2029";
      error_container = "#55364d";
      on_error_container = "#f68b9e";
      surface = "#15162e";
      on_surface = "#ece9f4";
      on_surface_variant = "#a5a7c6";
      surface_container_low = "#1a1b35";
      surface_container = "#20213d";
      surface_container_high = "#27284a";
      surface_container_highest = "#2e2f58";
      outline_variant = "#3e4166";
      shadow = "#0b0c1b";
      scrim = "#000000";
      hover = "#a0ddc0";
      on_hover = "#1d3029";
    };
        };
      };
  };
  home.stateVersion = "26.05";
}
