# 25.12.3 mediatek/mt7623
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/";
  sha256sums = {
    hash = "sha256-MvwcI1JMWYlSOJFZfmGLXHi8GvN11a5r5LLWqTHpEMU=";
    name = "mediatek_mt7623-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/sha256sums";
  };
  imagebuilder = {
    sha256 = "9324016208bef6e3791042c5c56449c944b148859244e55324b70d9119c81bbd";
    filename = "immortalwrt-imagebuilder-25.12.3-mediatek-mt7623.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-hTJM4/Z3a9M0hD4TX7OP2vzCd49tgxVbbRoCzoX5X+o=";
    name = "mediatek_mt7623-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "abe3a3c82a977573ee259f03bcd79733";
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
      "fitblk"
      "fstools"
      "kmod-crypto-hw-safexcel"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-abe3a3c82a977573ee259f03bcd79733";
    profiles = {
      bananapi_bpi-r2 = {
        device_packages = [
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb3"
          "kmod-ata-ahci"
        ];
      };
      unielec_u7623-02 = {
        device_packages = [
          "kmod-fs-vfat"
          "kmod-nls-cp437"
          "kmod-nls-iso8859-1"
          "kmod-mmc"
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb-ohci"
          "kmod-usb2"
          "kmod-usb3"
          "kmod-ata-ahci"
        ];
      };
      unielec_u7623-02-emmc-512m-legacy = {
        device_packages = [
          "kmod-fs-vfat"
          "kmod-nls-cp437"
          "kmod-nls-iso8859-1"
          "kmod-mmc"
          "mkf2fs"
          "e2fsprogs"
          "kmod-usb-ohci"
          "kmod-usb2"
          "kmod-usb3"
          "kmod-ata-ahci"
          "partx-utils"
        ];
      };
    };
  };
  kmods."6.12.122-1-abe3a3c82a977573ee259f03bcd79733" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/kmods/6.12.122-1-abe3a3c82a977573ee259f03bcd79733/";
    sourceInfo = {
      hash = "sha256-0EVcZXXiguHpcIx6LgerRHL+8NwtaLUCYdurU9nU3SE=";
      name = "kmods-mediatek_mt7623-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/kmods/6.12.122-1-abe3a3c82a977573ee259f03bcd79733/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/packages/";
    sourceInfo = {
      hash = "sha256-M6U2hTzJwHPKFciC3cqiWQp3KvPDemFdNXPvuiLzQ/I=";
      name = "mediatek_mt7623-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mediatek/mt7623/packages/packages.adb";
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
