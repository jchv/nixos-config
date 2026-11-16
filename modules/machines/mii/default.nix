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
      kernelPackages = pkgs.linuxPackages_latest.extend (_: prev: {
        gcadapter-oc-kmod = signKernelModules prev.gcadapter-oc-kmod;
      });
    };
    disko.devices = {
      disk = {
        root = {
          type = "disk";
          device = "/dev/disk/by-id/nvme-Samsung_SSD_990_PRO_4TB_S7KGNJ0X202693F";
          content = {
            type = "gpt";
            partitions = {
              ESP = {
                size = "1G";
                type = "EF00";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "defaults" ];
                };
              };
              luks = {
                size = "100%";
                content = {
                  type = "luks";
                  name = "cryptroot";
                  passwordFile = "/tmp/secret.key";
                  settings = {
                    allowDiscards = true;
                  };
                  content = {
                    type = "btrfs";
                    extraArgs = [ "-f" ];
                    subvolumes = {
                      "/root" = {
                        mountpoint = "/";
                        mountOptions = [
                          "compress=zstd"
                          "noatime"
                        ];
                      };
                      "/home" = {
                        mountpoint = "/home";
                        mountOptions = [
                          "compress=zstd"
                          "noatime"
                        ];
                      };
                      "/nix" = {
                        mountpoint = "/nix";
                        mountOptions = [
                          "compress=zstd"
                          "noatime"
                        ];
                      };
                      "/swap" = {
                        mountpoint = "/.swapvol";
                        swap.swapfile.size = "6G";
                      };
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
    hardware = {
      amdgpu.opencl.enable = true;
    };
    jchw = {
      desktop.kde.enable = true;
      vpn.namespace.enable = true;
    };
    networking.hostName = "mii";
    security.pam.services.login.fprintAuth = false;
    system.stateVersion = "22.05";
  };
}
