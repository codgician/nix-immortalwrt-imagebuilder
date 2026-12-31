# 25.12.3 mpc85xx/p2020
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/";
  sha256sums = {
    hash = "sha256-kGEzDUP+q93g/SWiWBnWJHfh4S94V4sj7Y9pRcJmPWM=";
    name = "mpc85xx_p2020-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/sha256sums";
  };
  imagebuilder = {
    sha256 = "61a53b312efc3d79b5d99c58f8248bcdb463eeb47a6bf08d51c4a8d2dd707e2f";
    filename = "immortalwrt-imagebuilder-25.12.3-mpc85xx-p2020.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-KQgcItkb2rX4Cvj64iHMTxrZnhzNWsoxzwfF0kZCwzc=";
    name = "mpc85xx_p2020-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "9bf657c3129935ab78a7e3054b00b1c3";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "automount"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-ath9k"
      "kmod-crypto-hw-talitos"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb2"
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
      "wpad-openssl"
    ];
    kmods_target = "6.12.122-1-9bf657c3129935ab78a7e3054b00b1c3";
    profiles = {
      cznic_turris1x = {
        device_packages = [
          "kmod-dsa-qca8k"
          "kmod-fs-ext4"
          "kmod-fs-f2fs"
          "kmod-fs-vfat"
          "kmod-gpio-pca953x"
          "kmod-hwmon-lm90"
          "kmod-leds-turris-1x"
          "kmod-phy-micrel"
          "kmod-phy-qca83xx"
          "kmod-rtc-ds1307"
          "kmod-usb-storage-uas"
          "kmod-usb3"
          "e2fsprogs"
          "mkf2fs"
        ];
      };
      freescale_p2020rdb = {
        device_packages = [
          "kmod-dsa-vsc73xx-platform"
          "kmod-gpio-pca953x"
          "kmod-hwmon-lm90"
          "kmod-rtc-ds1307"
        ];
      };
      watchguard_xtm330 = {
        device_packages = [
          "kmod-dsa-mv88e6xxx"
          "kmod-hwmon-w83793"
          "kmod-rtc-rs5c372a"
        ];
      };
    };
  };
  kmods."6.12.122-1-9bf657c3129935ab78a7e3054b00b1c3" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/kmods/6.12.122-1-9bf657c3129935ab78a7e3054b00b1c3/";
    sourceInfo = {
      hash = "sha256-I59F8Vs2n/19qU+izV1R19ZE0CayGh+DnmBsvtFv+K0=";
      name = "kmods-mpc85xx_p2020-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/kmods/6.12.122-1-9bf657c3129935ab78a7e3054b00b1c3/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/packages/";
    sourceInfo = {
      hash = "sha256-MXS19NeCE2RZ8XvOIZSpvgIf3ZAOARHNZLhMz8YRlRE=";
      name = "mpc85xx_p2020-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p2020/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_8548";
  feeds = import ./../../../packages/powerpc_8548.nix;
}
