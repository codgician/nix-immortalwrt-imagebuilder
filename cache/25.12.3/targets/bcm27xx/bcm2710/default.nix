# 25.12.3 bcm27xx/bcm2710
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/";
  sha256sums = {
    hash = "sha256-DYBKhyhbhu3KSIHEmWp3GbToj+3uUHemnR7u01ZF0HA=";
    name = "bcm27xx_bcm2710-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/sha256sums";
  };
  imagebuilder = {
    sha256 = "6cd8adabe4a93fef95677c64c17b9ac90b9eed3d6c9fa65b71f96fd7bd698354";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm27xx-bcm2710.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-BHIy67jgSrJpgOepf3fNMMHXMEcnD3IS7hE3Q3HfjuU=";
    name = "bcm27xx_bcm2710-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "62b32a4787d55b55191e93feac65adc5";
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
    kmods_target = "6.12.122-1-62b32a4787d55b55191e93feac65adc5";
    profiles = {
      rpi-3 = {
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
  kmods."6.12.122-1-62b32a4787d55b55191e93feac65adc5" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/kmods/6.12.122-1-62b32a4787d55b55191e93feac65adc5/";
    sourceInfo = {
      hash = "sha256-75gYCH9nyTIR7qspxB5mfqT08HVP5qhllPpt2YbQSd8=";
      name = "kmods-bcm27xx_bcm2710-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/kmods/6.12.122-1-62b32a4787d55b55191e93feac65adc5/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/packages/";
    sourceInfo = {
      hash = "sha256-JkjofUYQ9ZbLVUQVjH15Wl8VZZ9WSmnoVyQaeQywP1Y=";
      name = "bcm27xx_bcm2710-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2710/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a53";
  feeds = import ./../../../packages/aarch64_cortex-a53.nix;
}
