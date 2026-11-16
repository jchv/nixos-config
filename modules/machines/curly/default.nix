{ pkgs, ... }:
let
  signKernelModules =
    pkg:
    pkg.overrideAttrs (old: {
      postFixup = (old.postFixup or "") + ''
        while IFS= read -r -d $'\0' module; do
          ${pkgs.buildPackages.kmodigest}/bin/kmodigest "$module"
        done < <(find "$out/lib/modules" -name '*.ko' -type f -print0)
      '';
    });
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  config = {
    boot = {
      initrd.luks.devices.root = {
        name = "root";
        device = "/dev/disk/by-uuid/3b1ce9ad-69f9-460b-9472-799bf03fd423";
        allowDiscards = true;
      };
      kernelPackages = pkgs.linuxPackages_latest.extend (_: prev: {
        gcadapter-oc-kmod = signKernelModules prev.gcadapter-oc-kmod;
        vmware = signKernelModules prev.vmware;
      });
    };
    hardware = {
      amdgpu.opencl.enable = true;
      graphics.extraPackages = [
        pkgs.intel-media-driver
        pkgs.unfree.intel-ocl
        pkgs.intel-vaapi-driver
        pkgs.vpl-gpu-rt
      ];
    };
    jchw = {
      desktop.kde.enable = true;
      vpn.namespace.enable = true;
    };
    networking.hostName = "curly";
    system.stateVersion = "23.05";
    virtualisation.vmware.host.enable = true;
    services.loreserver = {
      enable = true;
    };
  };
}
