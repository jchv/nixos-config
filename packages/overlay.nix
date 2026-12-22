final: prev:
let
  inherit (prev) lib;
  inherit (final) callPackage;
  patchDesktopFilesForKioFuse =
    pkg:
    prev.symlinkJoin {
      name = "${pkg.name}-kio-fuse-workaround";
      paths = [ pkg ];
      postBuild = ''
        for dst in $out/share/applications/*.desktop
        do
          src=$(readlink $dst)
          unlink $dst
          echo "patching KDE protocols $src -> $dst"
          sed -e '/X-KDE-Protocols/ s/,sftp,smb//' $src > $dst
        done
      '';
    };
in
{
  unfree =
    if prev.config.allowUnfree then
      final
    else
      import prev.path {
        inherit (prev) overlays;
        config = prev.config // { allowUnfree = true; };
        localSystem = prev.stdenv.buildPlatform;
        crossSystem =
          if lib.systems.equals prev.stdenv.buildPlatform prev.stdenv.hostPlatform then
            null
          else
            prev.stdenv.hostPlatform;
      };
  firefoxAddons = lib.recurseIntoAttrs (callPackage ./firefox-addons { inherit (final) nur; });
  snes9x-emunwa = prev.snes9x-gtk.overrideAttrs (finalAttrs: oldAttrs: {
    pname = "snes9x-emunwa";
    version = "1.63-sa1";
    src = final.fetchFromGitHub {
      owner = "Skarsnik";
      repo = "snes9x-emunwa";
      tag = finalAttrs.version;
      fetchSubmodules = true;
      hash = "sha256-VCQOoYJVJxeIg6yX68r9q5squJop/nSOn5u1v2Xr7Q4=";
    };
    meta = oldAttrs.meta // {
      description = "GTK Snes9x emulator with Emulator Network Access support";
      homepage = "https://github.com/Skarsnik/snes9x-emunwa";
      license = oldAttrs.meta.license // {
        url = "${finalAttrs.meta.homepage}/blob/${finalAttrs.version}/LICENSE";
      };
      mainProgram = "snes9x-gtk";
    };
  });
  mullvad-upgrade-tunnel = final.buildGoModule (attrs: {
    pname = "mullvad-upgrade-tunnel";
    version = "1.0.6";
    src = final.fetchFromGitHub {
      owner = "mullvad";
      repo = "wgephemeralpeer";
      tag = "v${attrs.version}";
      hash = "sha256-Dut6XnWWjtrmuuCxqwdLN4rnicXp1+MgZLkmmnCaZUc=";
    };
    vendorHash = null;
    ldflags = [ "-X main.VERSION=v${attrs.version}" ];
  });
  kiofuse-mpv = patchDesktopFilesForKioFuse prev.mpv;
  kiofuse-vlc = patchDesktopFilesForKioFuse prev.vlc;
  element-desktop-wayland = prev.symlinkJoin {
    name = "element-desktop-wayland";
    paths = [ prev.element-desktop ];
    postBuild = ''
      . ${prev.makeWrapper}/nix-support/setup-hook
      unlink $out/bin/element-desktop
      makeWrapper '${prev.element-desktop}/bin/element-desktop' "$out/bin/element-desktop" \
        --add-flags --ozone-platform-hint=auto \
        --add-flags --enable-features=WaylandWindowDecorations \
        --add-flags --enable-wayland-ime
    '';
  };
  ruffle = prev.symlinkJoin {
    name = "ruffle-wrapped";
    paths = [
      prev.ruffle
      (prev.makeDesktopItem {
        name = "ruffle";
        icon = "ruffle";
        exec = "${prev.ruffle.out}/bin/ruffle %U";
        desktopName = "Ruffle Desktop";
        genericName = "Flash Emulator";
        terminal = false;
        mimeTypes = [
          "application/x-shockwave-flash"
          "application/vnd.adobe.flash.movie"
        ];
        categories = [
          "AudioVideo"
          "Player"
        ];
      })
      (prev.runCommand "ruffle-icon" { } ''
        mkdir -p $out/share/icons/hicolor/scalable/apps
        cp ${prev.ruffle.src}/desktop/assets/Assets.xcassets/RuffleMacIcon.iconset/icon_512x512@2x.png \
          $out/share/icons/hicolor/scalable/apps/ruffle.svg
      '')
    ];
  };
  keepassxc = prev.keepassxc.overrideAttrs (oldAttrs: {
    postPatch = (oldAttrs.postPatch or "") + ''
      # Fuck banks.
      substituteInPlace src/browser/BrowserPasskeys.cpp \
        --replace-fail "fdb141b25d84443e8a354698c205a502" "dd4ec289e01d41c9bb8970fa845d4bf2"
    '';
    checkPhase = "true";
  });
  ghidra-with-extensions = prev.ghidra.withExtensions (_: [
    prev.ghidra-extensions.ghidra-delinker-extension
    (prev.callPackage ./ghidra-gamecube-loader { })
  ]);
  # Hack: a variant of Zed forced to use AMDGPU iGPU since there seems to be issues with Arc/ANV.
  zed-editor-igpu = prev.symlinkJoin {
    name = "zed-editor-igpu";
    paths = [ prev.zed-editor ];
    postBuild = ''
      . ${prev.makeWrapper}/nix-support/setup-hook
      unlink $out/bin/zeditor
      makeWrapper '${prev.zed-editor}/bin/zeditor' "$out/bin/zeditor" \
        --set-default MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE 1 \
        --set-default MESA_VK_DEVICE_SELECT "1002:164e"
    '';
  };
  deadbeef-with-plugins = prev.symlinkJoin {
    pname = "deadbeef-with-plugins";
    inherit (prev.deadbeef) version;

    paths = [
      prev.deadbeef
      prev.deadbeefPlugins.vgmstream
      prev.deadbeefPlugins.pxtone
    ];

    nativeBuildInputs = [ prev.makeWrapper ];

    postBuild = ''
      wrapProgram $out/bin/deadbeef \
        --set DEADBEEF_PLUGIN_DIR "$out/lib/deadbeef"
    '';

    meta = prev.deadbeef.meta;
  };

  kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
    plasma-login-manager = kprev.plasma-login-manager.overrideAttrs (old: {
      # https://invent.kde.org/plasma/plasma-login-manager/-/merge_requests/123
      patches = (old.patches or [ ]) ++ [ ./plasma-login-manager/dpms-mr-123.patch ];
    });

    krdp = kprev.krdp.overrideAttrs (old: {
      version = "6.8.80";
      src = prev.fetchFromGitHub {
        owner = "KDE";
        repo = "krdp";
        rev = "feea00a918e4904f544a5fb9892cdfac3eca672c";
        hash = "sha256-trRylsYq5Wft4FMX02XYtJsYjfQA6YbIUlVTu/A9wL8=";
      };
      patches = [ ./krdp-audio/exclusive-audio.patch ];
      buildInputs = old.buildInputs ++ [ prev.pipewire ];
    });
  });
}
