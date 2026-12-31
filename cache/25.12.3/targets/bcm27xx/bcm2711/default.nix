# 25.12.3 bcm27xx/bcm2711
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/";
  sha256sums = {
    hash = "sha256-XmT+fvG6XbEwAwmpXd22/VF+vjMCqL11CnMzgc1Am8U=";
    name = "bcm27xx_bcm2711-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/sha256sums";
  };
  imagebuilder = {
    sha256 = "bed1caace829ca95623424bbef966ad3bc2ccab86114b774c8de095efb92b0bb";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm27xx-bcm2711.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-5GKzr7gr6n9ldLxPT0g5IW7oanb/LKy1dpfZM30wAs0=";
    name = "bcm27xx_bcm2711-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a72";
    linux_kernel = {
      release = "1";
      vermagic = "f1dab9c950641ee37a72d14103c1dbbb";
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
    kmods_target = "6.12.122-1-f1dab9c950641ee37a72d14103c1dbbb";
    profiles = {
      rpi-4 = {
        device_packages = [
          "cypress-firmware-43455-sdio"
          "brcmfmac-nvram-43455-sdio"
          "kmod-brcmfmac"
          "wpad-openssl"
          "kmod-i2c-bcm2835"
          "kmod-spi-bcm2835"
          "kmod-spi-bcm2835-aux"
          "kmod-i2c-brcmstb"
          "kmod-usb-net-lan78xx"
          "kmod-usb-net-rtl8152"
          "kmod-r8169"
        ];
      };
    };
  };
  kmods."6.12.122-1-f1dab9c950641ee37a72d14103c1dbbb" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/kmods/6.12.122-1-f1dab9c950641ee37a72d14103c1dbbb/";
    sourceInfo = {
      hash = "sha256-HIVl1QYq5x8m7nrADslvZWKa9vvZiW7gYXUFzbflGVM=";
      name = "kmods-bcm27xx_bcm2711-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/kmods/6.12.122-1-f1dab9c950641ee37a72d14103c1dbbb/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/packages/";
    sourceInfo = {
      hash = "sha256-o2mnSn7PDvniNyr7wspL1AIXbcWrVBhzuWV30pb5dPY=";
      name = "bcm27xx_bcm2711-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm27xx/bcm2711/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a72";
  feeds = import ./../../../packages/aarch64_cortex-a72.nix;
}
