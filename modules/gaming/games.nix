{ pkgs, config, ... }:

{
  #### 🎮 Steam (OFICJALNY moduł NixOS) ####
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    
    # GameScope dla Steam
    gamescopeSession.enable = true;
    
    # Dodatkowe pakiety dla Steam
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
  };

  #### 🕹️ GameMode ####
  programs.gamemode.enable = true;

  #### 🎮 Lutris + Wine + narzędzia ####
  environment.systemPackages = with pkgs; [
    lutris
    wineWowPackages.stable
    winetricks
    protonup-qt
    gamescope
    mangohud
    vulkan-tools
    mesa-demos
    
    # Helper script dla GameScope profili
    (pkgs.writeScriptBin "gamescope-profile" ''
      #!/usr/bin/env bash
      # GameScope Profile Launcher dla Legion Go (2560x1600 @ 144Hz)
      
      PROFILE="''${1:-handheld}"
      shift
      COMMAND="$@"

      case "$PROFILE" in
        handheld)
          echo "🎮 Profil: HANDHELD (1200p upscaled, 60 FPS) - ZALECANE"
          exec ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 1920 -h 1200 -r 60 -F fsr --force-grab-cursor -- $COMMAND
          ;;
        performance)
          echo "⚡ Profil: PERFORMANCE (1440p upscaled, 90 FPS + GameMode)"
          exec ${pkgs.gamemode}/bin/gamemoderun ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 2560 -h 1440 -r 90 -F fsr --force-grab-cursor -- $COMMAND
          ;;
        battery)
          echo "🔋 Profil: BATTERY SAVER (900p upscaled, 40 FPS)"
          exec ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 1440 -h 900 -r 40 -F fsr -- $COMMAND
          ;;
        docked)
          echo "🖥️ Profil: DOCKED (4K output, 1440p internal)"
          exec ${pkgs.gamescope}/bin/gamescope -W 3840 -H 2160 -w 2560 -h 1440 -r 60 -F fsr -- $COMMAND
          ;;
        ultra)
          echo "🚀 Profil: ULTRA (Native 1600p, 60 FPS + GameMode)"
          MANGOHUD=1 exec ${pkgs.gamemode}/bin/gamemoderun ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 2560 -h 1600 -r 60 --force-grab-cursor -- $COMMAND
          ;;
        highrefresh)
          echo "🎯 Profil: HIGH REFRESH (1200p, 120 FPS dla esports)"
          exec ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 1920 -h 1200 -r 120 -F fsr --force-grab-cursor -- $COMMAND
          ;;
        debug)
          echo "🛠 Profil: DEBUG (z logami i MangoHud)"
          MANGOHUD=1 MANGOHUD_CONFIG=fps,gpu_temp,cpu_temp,ram,vram exec ${pkgs.gamescope}/bin/gamescope -W 2560 -H 1600 -w 1920 -h 1200 -r 60 -F fsr --stats-path /tmp/gamescope-stats.txt -- $COMMAND
          ;;
        *)
          echo "❌ Nieznany profil: $PROFILE"
          echo ""
          echo "Dostępne profile dla Legion Go (2560x1600 @ 144Hz):"
          echo "  handheld     - Balanced (1920x1200 @ 60 FPS) ⭐ ZALECANE"
          echo "  performance  - Performance (2560x1440 @ 90 FPS + GameMode)"
          echo "  battery      - Battery Saver (1440x900 @ 40 FPS)"
          echo "  docked       - Docked mode (4K output)"
          echo "  ultra        - Ultra (Native 2560x1600 @ 60 FPS)"
          echo "  highrefresh  - High Refresh (1920x1200 @ 120 FPS dla esports)"
          echo "  debug        - Debug (z logami i MangoHud)"
          exit 1
          ;;
      esac
    '')
  ];

  #### ⚙️ AMD / RADV / ACO ####
  environment.sessionVariables = {
    AMD_VULKAN_ICD = "RADV";
    RADV_PERFTEST = "aco";
    AMD_SHADER_CACHE_PATH = "/mnt/data/.cache/amd";
    WINEDEBUG = "-all";
    GAMESCOPE_AUTO_FRAMERATE = "1";
    ENABLE_VKBASALT = "1";
  };

  #### 📊 Audio (32-bit dla Steam / Wine) ####
  services.pipewire = {
    alsa.support32Bit = true;
    jack.enable = true;
  };
}
