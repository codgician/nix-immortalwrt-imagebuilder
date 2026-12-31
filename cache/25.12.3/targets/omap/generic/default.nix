# 25.12.3 omap/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/";
  sha256sums = {
    hash = "sha256-2iAyWyTm4ak5/95UvOLoXiop31XhAyFOgbZqTgrqZG8=";
    name = "omap_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "d388943e29ea630d58ea8175a63a9cad1467cf6d9418ddcfcf4ebdf710a209b5";
    filename = "immortalwrt-imagebuilder-25.12.3-omap-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Gg1cVDltF2+qwHLV3VNgyAFSZ7oC0pY8UqFwIwBKwnk=";
    name = "omap_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a8_vfpv3";
    linux_kernel = {
      release = "1";
      vermagic = "0a61d85b185bba24c7c96eaba06352dc";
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
      "e2fsprogs"
      "firewall4"
      "fstools"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-0a61d85b185bba24c7c96eaba06352dc";
    profiles = {
      ti_am335x-bone-black = {
        device_packages = [ ];
      };
      ti_am335x-evm = {
        device_packages = [ ];
      };
      ti_omap3-beagle = {
        device_packages = [
          "kmod-usb-net-asix"
          "kmod-usb-net-asix-ax88179"
          "kmod-usb-net-hso"
          "kmod-usb-net-kaweth"
          "kmod-usb-net-pegasus"
          "kmod-usb-net-mcs7830"
          "kmod-usb-net-smsc95xx"
          "kmod-usb-net-dm9601-ether"
        ];
      };
      ti_omap4-panda = {
        device_packages = [ "kmod-usb-net-smsc95xx" ];
      };
    };
  };
  kmods."6.12.122-1-0a61d85b185bba24c7c96eaba06352dc" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/kmods/6.12.122-1-0a61d85b185bba24c7c96eaba06352dc/";
    sourceInfo = {
      hash = "sha256-1BSpsbwtb7jRlDZX09XDJWuI/ZxMucl7aZZ7yp6CW/I=";
      name = "kmods-omap_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/kmods/6.12.122-1-0a61d85b185bba24c7c96eaba06352dc/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/packages/";
    sourceInfo = {
      hash = "sha256-8k+YyMdrSAy++E/EBlzD9P70faMjSTkVzm1Sjqu2zpY=";
      name = "omap_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/omap/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a8_vfpv3";
  feeds = import ./../../../packages/arm_cortex-a8_vfpv3.nix;
}
