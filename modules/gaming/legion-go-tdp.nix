{ pkgs, ... }:

{
  #### 🎮 Legion Go - TDP Control & Power Management ####

   # Moduł kernel dla AMD Ryzen SMU
  boot.extraModulePackages = [ config.boot.kernelPackages.ryzen-smu ];
  boot.kernelModules = [ "ryzen_smu" ];
  
  # RyzenAdj dla kontroli TDP
  environment.systemPackages = with pkgs; [
    ryzenadj
    
    # Helper script dla TDP profili
    (pkgs.writeScriptBin "legion-tdp" ''
      #!/usr/bin/env bash
      # Legion Go TDP Control (AMD 7840U: 15W-30W)
      
      if [ "$EUID" -ne 0 ]; then 
        echo "❌ Wymagane uprawnienia root. Użyj: sudo legion-tdp [profil]"
        exit 1
      fi
      
      PROFILE="''${1:-balanced}"
      
      case "$PROFILE" in
        battery)
          echo "🔋 Profil: BATTERY (12W TDP)"
          ${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=12000 --fast-limit=15000 --slow-limit=12000 --tctl-temp=85
          ;;
        balanced)
          echo "⚖️ Profil: BALANCED (15W TDP) - ZALECANE"
          ${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=15000 --fast-limit=20000 --slow-limit=15000 --tctl-temp=90
          ;;
        performance)
          echo "⚡ Profil: PERFORMANCE (20W TDP)"
          ${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=20000 --fast-limit=25000 --slow-limit=20000 --tctl-temp=95
          ;;
        turbo)
          echo "🚀 Profil: TURBO (25W TDP - krótkie sesje)"
          ${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=25000 --fast-limit=30000 --slow-limit=25000 --tctl-temp=95
          ;;
        max)
          echo "🔥 Profil: MAX (30W TDP - tylko docked!)"
          ${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=30000 --fast-limit=35000 --slow-limit=30000 --tctl-temp=95
          ;;
        status)
          echo "📊 Aktualny stan TDP:"
          ${pkgs.ryzenadj}/bin/ryzenadj --info
          ;;
        *)
          echo "❌ Nieznany profil: $PROFILE"
          echo ""
          echo "Dostępne profile TDP dla Legion Go (AMD 7840U):"
          echo "  battery      - 12W (maksymalna żywotność baterii)"
          echo "  balanced     - 15W (zalecane, dobry balans) ⭐"
          echo "  performance  - 20W (wyższa wydajność)"
          echo "  turbo        - 25W (krótkie sesje, wyższe temps)"
          echo "  max          - 30W (tylko docked, max wydajność)"
          echo "  status       - Pokaż aktualny stan"
          echo ""
          echo "Przykład: sudo legion-tdp performance"
          exit 1
          ;;
      esac
      
      echo "✅ TDP ustawione pomyślnie"
    '')
  ];
  
  # Udev rules dla RyzenAdj (dostęp bez sudo - opcjonalnie)
  # services.udev.extraRules = ''
  #   KERNEL=="msr", MODE="0660", GROUP="wheel"
  # '';
  
  # CPU Governor - performance dla gaming
  powerManagement.cpuFreqGovernor = "schedutil";  # lub "performance" dla max FPS

  # Automatyczne ustawienie TDP przy starcie systemu
  systemd.services.legion-tdp-startup = {
    description = "Set Legion Go TDP on startup";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-modules-load.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.ryzenadj}/bin/ryzenadj --stapm-limit=15000 --fast-limit=20000 --slow-limit=15000 --tctl-temp=90";
      RemainAfterExit = true;
    };
  };

}
