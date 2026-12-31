# 25.12.3 bcm47xx/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/";
  sha256sums = {
    hash = "sha256-CiXmoBxWvb+wgyDjchuaKi5+aBo1llgvlKH/wPzilXM=";
    name = "bcm47xx_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "3235a6261b02c69a1f74be7c21e0e6e00ec1653dc16e58ebb9c820e60cc2e32d";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm47xx-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Jdp6YcDrWtz8SXcR/I3TnogAE+Nkz7qtFIKKtmmwTg0=";
    name = "bcm47xx_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "f8723301022781a7c181228c058b36bf";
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
      "nvram"
      "odhcp6c"
      "odhcpd-ipv6only"
      "otrx"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "swconfig"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-openssl"
    ];
    kmods_target = "6.12.122-1-f8723301022781a7c181228c058b36bf";
    profiles = {
      linksys_e3000-v1 = {
        device_packages = [
          "kmod-bgmac"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      linksys_wrt610n-v1 = {
        device_packages = [
          "kmod-tg3"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      linksys_wrt610n-v2 = {
        device_packages = [
          "kmod-bgmac"
          "kmod-b43"
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      standard = {
        device_packages = [
          "kmod-b44"
          "kmod-bgmac"
          "kmod-tg3"
        ];
      };
    };
  };
  kmods."6.12.122-1-f8723301022781a7c181228c058b36bf" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/kmods/6.12.122-1-f8723301022781a7c181228c058b36bf/";
    sourceInfo = {
      hash = "sha256-QsYlJfPDwIB+Ez+4FyDfQ6NBASIn49yoWBEgQKJmNJk=";
      name = "kmods-bcm47xx_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/kmods/6.12.122-1-f8723301022781a7c181228c058b36bf/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/packages/";
    sourceInfo = {
      hash = "sha256-JrUThkqFCMxmQGAyv/fe7P0z0scjLbm4qmZxgep052A=";
      name = "bcm47xx_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_mips32";
  feeds = import ./../../../packages/mipsel_mips32.nix;
}
