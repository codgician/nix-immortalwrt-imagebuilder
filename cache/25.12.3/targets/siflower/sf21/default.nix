# 25.12.3 siflower/sf21
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/";
  sha256sums = {
    hash = "sha256-FZUDyEo92y+HoQYpvn0dS8+jER1k1xVRXZ+ijZ4zIW8=";
    name = "siflower_sf21-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/sha256sums";
  };
  imagebuilder = {
    sha256 = "fb4284b9dc71975548d8002eb066a220edf126487344688d1d793d2e47629bfd";
    filename = "immortalwrt-imagebuilder-25.12.3-siflower-sf21.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Yctp/v8ekeLlb9OoWrwCiEwoToOFgG5kh9maKWu9OGw=";
    name = "siflower_sf21-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "fb53c7e6a396f7292c7c76b74588afd7";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fitblk"
      "fstools"
      "kmod-gpio-button-hotplug"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-fb53c7e6a396f7292c7c76b74588afd7";
    profiles = {
      bananapi_bpi-rv2-nand = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-phy-sf21-usb"
          "kmod-phy-airoha-en8811h"
          "kmod-rtc-pcf8563"
          "kmod-i2c-designware-platform"
        ];
      };
      bananapi_bpi-rv2-nor = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-phy-sf21-usb"
          "kmod-phy-airoha-en8811h"
          "kmod-rtc-pcf8563"
          "kmod-i2c-designware-platform"
        ];
      };
    };
  };
  kmods."6.12.122-1-fb53c7e6a396f7292c7c76b74588afd7" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/kmods/6.12.122-1-fb53c7e6a396f7292c7c76b74588afd7/";
    sourceInfo = {
      hash = "sha256-mlW7G67A75PXrIuu7VLr1Zth5ER58q4Qb24x7NBpbSU=";
      name = "kmods-siflower_sf21-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/kmods/6.12.122-1-fb53c7e6a396f7292c7c76b74588afd7/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/packages/";
    sourceInfo = {
      hash = "sha256-e4guLRMYtw122hNdSuHmBddH5Mf0FJKBIKCDtmIyXvs=";
      name = "siflower_sf21-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/siflower/sf21/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
