# 25.12.3 mediatek/mt7629
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/";
  sha256sums = {
    hash = "sha256-CcYVOUZxDXPWaLP+gfiScTEhl6V6QO0UYr1eN5CexrQ=";
    name = "mediatek_mt7629-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/sha256sums";
  };
  imagebuilder = {
    sha256 = "717b6ad7e14fe79df5069cdc31e481d21b0c3dfe8a651d2eda5572b40b5288b3";
    filename = "immortalwrt-imagebuilder-25.12.3-mediatek-mt7629.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-ADzUaCaeRAWiJn2Ki+EVgNBMawllOGFqM+jabPwmk+Q=";
    name = "mediatek_mt7629-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7";
    linux_kernel = {
      release = "1";
      vermagic = "cde6480f017da8b30e4f0e8383ce05db";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "autocore"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-cde6480f017da8b30e4f0e8383ce05db";
    profiles = {
      iptime_a6004mx = {
        device_packages = [
          "kmod-usb3"
          "uboot-envtools"
        ];
      };
      linksys_ea7500-v3 = {
        device_packages = [
          "kmod-usb3"
          "uboot-envtools"
        ];
      };
      mediatek_mt7629-rfb = {
        device_packages = [ "swconfig" ];
      };
      netgear_ex6250-v2 = {
        device_packages = [ "uboot-envtools" ];
      };
      tplink_eap225-v5 = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-cde6480f017da8b30e4f0e8383ce05db" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/kmods/6.12.122-1-cde6480f017da8b30e4f0e8383ce05db/";
    sourceInfo = {
      hash = "sha256-EzXW++uFGYypk4649b66M2rPkiFTMJaH5hO6DECSN8s=";
      name = "kmods-mediatek_mt7629-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/kmods/6.12.122-1-cde6480f017da8b30e4f0e8383ce05db/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/packages/";
    sourceInfo = {
      hash = "sha256-rOXGslh//tk5JhU3xYGHxSbS0ewgwPMDzxunUy2tdy0=";
      name = "mediatek_mt7629-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7629/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7";
  feeds = import ./../../../packages/arm_cortex-a7.nix;
}
