{
  imports = [
    ./common.nix
  ];
  config = {
    boot = {
      binfmt.emulatedSystems = [ "aarch64-linux" ];
      loader = {
        systemd-boot = {
          enable = true;
          memtest86.enable = true;
          netbootxyz.enable = true;
          edk2-uefi-shell.enable = true;
        };
        efi.canTouchEfiVariables = true;
      };
      kernel.sysctl = {
        # Increase max file limit
        "fs.file-max" = 2097152;
      };
    };
    hardware = {
      cpu.amd.updateMicrocode = true;
      cpu.intel.updateMicrocode = true;
    };
    services = {
      # Enable firmware updater.
      fwupd.enable = true;
      openssh = {
        hostKeys = [
          {
            type = "mldsa44-ed25519";
            path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
          }
        ];
        settings.X11Forwarding = true;
      };
    };
    sops = {
      age.keyFile = "/var/lib/sops-nix/age-pq.txt";
      gnupg.sshKeyPaths = [ ];
    };
    # Localization/internationalization
    console.keyMap = "us";
    i18n = {
      defaultLocale = "en_US.UTF-8";
      supportedLocales = [
        "en_US.UTF-8/UTF-8"
        "ja_JP.UTF-8/UTF-8"
        "ko_KR.UTF-8/UTF-8"
      ];
    };
    programs.systemtap.enable = true;
    programs.zsh = {
      ohMyZsh = {
        enable = true;
        plugins = [
          "git"
          "man"
        ];
        theme = "agnoster";
      };
    };
    security = {
      # Allow sudo using ssh-agent authentication
      pam.sshAgentAuth.enable = true;
      # Enable rtkit for realtime priority.
      rtkit.enable = true;
    };
    # Use systemd-oomd
    systemd.oomd = {
      enable = true;
      enableRootSlice = true;
      enableUserSlices = true;
    };
  };
}
