# 25.12.3 bcm27xx/bcm2712
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/";
  sha256sums = {
    hash = "sha256-juf8veaX8mRbKg9raQSuZx41bJK+lKWcVibNxO8vBFc=";
    name = "bcm27xx_bcm2712-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/sha256sums";
  };
  imagebuilder = {
    sha256 = "3c882a5710e7e1daa876fcd20842e1a39b0aca6f8ff649fe10fd8649df9a371c";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm27xx-bcm2712.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-E1RuLhez9bzUl3z4y6YZS5qWQlVlLYdqOHlF7briSzI=";
    name = "bcm27xx_bcm2712-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a76";
    linux_kernel = {
      release = "1";
      vermagic = "4687e5daa2fed9385026d5c982e19a6d";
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
    kmods_target = "6.12.122-1-4687e5daa2fed9385026d5c982e19a6d";
    profiles = {
      rpi-5 = {
        device_packages = [
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-openssl"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-i2c-brcmstb"
          "kmod-i2c-designware-platform"
          "kmod-spi-dw-mmio"
          "kmod-hwmon-pwmfan"
          "kmod-thermal"
          "kmod-usb-net-lan78xx"
          "kmod-usb-net-rtl8152"
          "kmod-r8169"
        ];
      };
    };
  };
  kmods."6.12.122-1-4687e5daa2fed9385026d5c982e19a6d" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/kmods/6.12.122-1-4687e5daa2fed9385026d5c982e19a6d/";
    sourceInfo = {
      hash = "sha256-Enilj+SUB98+doZ0YJc8AaSP+L4ToW8lYM2xEvZp4lc=";
      name = "kmods-bcm27xx_bcm2712-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/kmods/6.12.122-1-4687e5daa2fed9385026d5c982e19a6d/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/packages/";
    sourceInfo = {
      hash = "sha256-v10mSoN5XrSMRm0bC/oALZ3DXj99VD8f47FOSE6KQAs=";
      name = "bcm27xx_bcm2712-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2712/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a76";
  feeds = import ./../../../packages/aarch64_cortex-a76.nix;
}
