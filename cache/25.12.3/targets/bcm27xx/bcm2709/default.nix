# 25.12.3 bcm27xx/bcm2709
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/";
  sha256sums = {
    hash = "sha256-2LaUjeIpFUAV0dLkaFbojDVHuLKf+8s/0ItDuQRHI5M=";
    name = "bcm27xx_bcm2709-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/sha256sums";
  };
  imagebuilder = {
    sha256 = "dafac074ee9c02a47393471710f36ba49993ab71f2c132bd9289e29d37804933";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm27xx-bcm2709.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Pt8bDsTIrkiWzU09Ht/WtNjTSK+VHFeDxiN5dW8EVws=";
    name = "bcm27xx_bcm2709-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "c616a6ef63b77ebdaa49d070458cae65";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "autocore"
      "automount"
      "base-files"
      "bcm27xx-gpu-fw"
      "bcm27xx-utils"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-fs-vfat"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-nls-cp437"
      "kmod-nls-iso8859-1"
      "kmod-sound-arm-bcm2835"
      "kmod-sound-core"
      "kmod-usb-hid"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "luci-app-cpufreq"
      "mkf2fs"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
    ];
    kmods_target = "6.12.122-1-c616a6ef63b77ebdaa49d070458cae65";
    profiles = {
      rpi-2 = {
        device_packages = [
          "cypress-firmware-43430-sdio"
          "brcmfmac-nvram-43430-sdio"
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-openssl"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-spi-bcm2835-aux"
        ];
      };
    };
  };
  kmods."6.12.122-1-c616a6ef63b77ebdaa49d070458cae65" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/kmods/6.12.122-1-c616a6ef63b77ebdaa49d070458cae65/";
    sourceInfo = {
      hash = "sha256-pzRsp4V6im/++hZw+haES+4nIkJBfIid5gHWkC60zF4=";
      name = "kmods-bcm27xx_bcm2709-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/kmods/6.12.122-1-c616a6ef63b77ebdaa49d070458cae65/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/packages/";
    sourceInfo = {
      hash = "sha256-P1M2JC1TyiESIMyJxIdycqSrJRmDZXJbV3Q3dSDtRgo=";
      name = "bcm27xx_bcm2709-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2709/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_neon-vfpv4.nix;
}
