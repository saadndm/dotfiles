{
  lib,
  pkgs,
  perSystem,
  ...
}:
{
  programs = {
    kitty = {
      enable = true;
      font.name = "JetBrainsMono Nerd Font Mono";
      shellIntegration.enableFishIntegration = true;
      settings = {
        confirm_os_window_close = 0;
        dynamic_background_opacity = true;
        background_opacity = lib.mkForce "0.8";
      };
    };
    mpv = {
      enable = true;
      scripts = with pkgs.mpvScripts; [
        uosc
        sponsorblock
      ];
      config = {
        profile = "high-quality";
        ytdl-format = "bestvideo[height<=2160][vcodec^=vp9.2]+bestaudio/best";
        demuxer-max-bytes = "1G";
        demuxer-max-back-bytes = "200M";
        demuxer-readahead-secs = 60;
        vo = "gpu-next";
        gpu-api = "vulkan";
        target-colorspace-hint = "yes";
        tone-mapping = "clip";
        hdr-compute-peak = "no";
      };
    };
    sioyek = {
      enable = true;
    };
    obs-studio = {
      enable = true;
    };
    ghostty = {
      enable = true;
      package = perSystem.ghostty.default;
      enableFishIntegration = true;
      settings = {
        custom-shader = "./shaders/cursor_warp.glsl";
        font-family = "JetBrainsMono Nerd Font Mono";
        confirm-close-surface = false;
        quit-after-last-window-closed = false;
        window-padding-balance = true;
        window-padding-color = "background";
        clipboard-paste-protection = false;
        cursor-style = "bar";
        background-opacity = 0.8;
        background-blur = true;
        shell-integration-features = "cursor,no-sudo,title,ssh-env,ssh-terminfo,path";
        keybind = [
          "ctrl+backspace=text:\\x17"
          "ctrl+enter=unbind"
        ];
      };
    };
    vicinae = {
      enable = true;
      package = pkgs.vicinae.overrideAttrs (oldAttrs: {
        postPatch = (oldAttrs.postPatch or "") + ''
          substituteInPlace src/server/src/services/keybinding/keybinding-service.hpp \
            --replace-fail 'event->key() == Qt::Key_J;' 'event->key() == Qt::Key_N;' \
            --replace-fail 'event->key() == Qt::Key_K;' 'event->key() == Qt::Key_P;'
        '';
      });
      settings = {
        keybinding = "vim";
        keybinds = {
          "action.new" = "control+shift+N";
          "open-search-filter" = "control+shift+F";
        };
      };
      systemd.enable = true;
      enableFirefoxIntegration = true;
    };
  };

  services = {
    kdeconnect = {
      enable = true;
      indicator = true;
    };
    wpaperd = {
      enable = true;
      settings = {
        default = {
          duration = "30m";
          mode = "center";
        };
        any.path = "~/dotfiles/wallpapers";
      };
    };
  };

  home.packages = with pkgs; [
    impala
    waybar
    mako
    wiremix
    hyprpicker
    yt-dlp
    libqalculate
    bluetui
    obsidian
    xournalpp
    pinta
    typst
    vesktop
    hyprlock
    hypridle
    imv
    (prismlauncher.override {
      jdks = [
        temurin-bin-8
        temurin-bin-25
      ];
      additionalLibs = with pkgs; [
        libxkbcommon
        fontconfig
      ];
    })
    racket
    upower
    intel-gpu-tools
    brightnessctl
    wireplumber
    wl-clipboard
    libnotify
    wayfreeze
    slurp
    grim
    wtype
    libreoffice-fresh
    hunspell
    hunspellDicts.uk_UA
    sunsetr
    bruno
    # reuse temurin for maven instead of openjdk 21 fallback
    (intellij-idea.override {
      maven = maven.override { jdk_headless = temurin-bin-25; };
    })
    virt-manager
    (looking-glass-client.overrideAttrs (oldAttrs: {
      src = fetchFromGitHub {
        owner = "gnif";
        repo = "LookingGlass";
        rev = "86b83f3e23a62a2a44f41a8a1fb919d3598a2d5b";
        hash = "sha256-1hJZ7i6EOnS5HbxH5nCxogkDMzCUxOihX01LqHCgFoA=";
        fetchSubmodules = true;
      };
      patches = [ ];
      buildInputs = oldAttrs.buildInputs ++ [
        elfutils
        fuse3
        libunwind
      ];
    }))
    kdePackages.kdenlive
    seahorse
    heroic
    android-tools
    qbittorrent
    pkgs.master.claude-code
    pkgs.master.codex
    pkgs.master.t3code
    zed-editor
  ];
}
