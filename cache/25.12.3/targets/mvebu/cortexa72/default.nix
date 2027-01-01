# 25.12.3 mvebu/cortexa72
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/";
  sha256sums = {
    hash = "sha256-ODO4Y0qsdexTgRvhKLBZJRbKlSZEjjokxZZY+CKJlrc=";
    name = "mvebu_cortexa72-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/sha256sums";
  };
  imagebuilder = {
    sha256 = "6470a698926d45dffc754398623b073a3c02b77b57b27d7d407971515de28afb";
    filename = "immortalwrt-imagebuilder-25.12.3-mvebu-cortexa72.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-6IHhFC5aa3Xx31q5IyBpRv5ROAOw7beDPBWv2rIR0BU=";
    name = "mvebu_cortexa72-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a72";
    linux_kernel = {
      release = "1";
      vermagic = "d6776c7339f68fd1a45fad679891ffe8";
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
      "e2fsprogs"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-d6776c7339f68fd1a45fad679891ffe8";
    profiles = {
      checkpoint_v-80 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-nct7802"
          "kmod-rtc-ds1307"
        ];
      };
      checkpoint_v-81 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-nct7802"
          "kmod-rtc-ds1307"
        ];
      };
      globalscale_mochabin = {
        device_packages = [ "kmod-dsa-mv88e6xxx" ];
      };
      iei_puzzle-m901 = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
      iei_puzzle-m902 = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
      marvell_armada7040-db = {
        device_packages = [ ];
      };
      marvell_armada8040-db = {
        device_packages = [ ];
      };
      marvell_clearfog-gt-8k = {
        device_packages = [
          "kmod-i2c-mux-pca954x"
          "kmod-crypto-hw-safexcel"
        ];
      };
      marvell_macchiatobin-doubleshot = {
        device_packages = [ "kmod-i2c-mux-pca954x" ];
      };
      marvell_macchiatobin-singleshot = {
        device_packages = [ "kmod-i2c-mux-pca954x" ];
      };
      mikrotik_rb5009 = {
        device_packages = [
          "kmod-i2c-gpio"
          "yafut"
          "kmod-dsa-mv88e6xxx"
        ];
      };
      solidrun_clearfog-pro = {
        device_packages = [
          "kmod-i2c-mux-pca954x"
          "kmod-dsa-mv88e6xxx"
        ];
      };
    };
  };
  kmods."6.12.122-1-d6776c7339f68fd1a45fad679891ffe8" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/kmods/6.12.122-1-d6776c7339f68fd1a45fad679891ffe8/";
    sourceInfo = {
      hash = "sha256-GzcO5jKfvtwtv0VMzF3g4XpzUcHCT8577onH696oxho=";
      name = "kmods-mvebu_cortexa72-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/kmods/6.12.122-1-d6776c7339f68fd1a45fad679891ffe8/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/packages/";
    sourceInfo = {
      hash = "sha256-KljE10+kwP/8e2TYkzaYbWvemPrf5qCa3oYt4hacuGw=";
      name = "mvebu_cortexa72-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mvebu/cortexa72/packages/packages.adb";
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
