# 25.12.3 mxs/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/";
  sha256sums = {
    hash = "sha256-6PP0fWhraLJmnifEsCbVyzxSSV89CDg3Zr4jQ6Abu0Y=";
    name = "mxs_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "f020faeb95fc53e0857e6e90b0d310830b32113176a4d51c72cf7d70828db14c";
    filename = "immortalwrt-imagebuilder-25.12.3-mxs-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-v0GJReYBzyyGhRIP2PKOuSDfHU4tsnBii0lprDxy4jw=";
    name = "mxs_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_arm926ej-s";
    linux_kernel = {
      release = "1";
      vermagic = "275551e6a593be363cf0660d0ab5d1a2";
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-275551e6a593be363cf0660d0ab5d1a2";
    profiles = {
      i2se_duckbill = {
        device_packages = [
          "-dnsmasq"
          "-firewall4"
          "-mtd"
          "-nftables"
          "-odhcpd-ipv6only"
          "-ppp"
          "-kmod-nft-offload"
          "uboot-envtools"
          "kmod-leds-gpio"
        ];
      };
      olinuxino_maxi = {
        device_packages = [
          "kmod-usb-net-smsc95xx"
          "kmod-pinctrl-mcp23s08-i2c"
          "kmod-pinctrl-mcp23s08-spi"
          "kmod-leds-gpio"
          "kmod-sound-core"
        ];
      };
      olinuxino_micro = {
        device_packages = [
          "kmod-pinctrl-mcp23s08-spi"
          "kmod-pinctrl-mcp23s08-i2c"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-275551e6a593be363cf0660d0ab5d1a2" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/kmods/6.12.122-1-275551e6a593be363cf0660d0ab5d1a2/";
    sourceInfo = {
      hash = "sha256-yqBFT3DrqvJ/NGV5mNaiWDkUCgWidDA4+XfqX8O9oSQ=";
      name = "kmods-mxs_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/kmods/6.12.122-1-275551e6a593be363cf0660d0ab5d1a2/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/packages/";
    sourceInfo = {
      hash = "sha256-VJo3AX3vDcc4x6xzy8fflDgILenxaT84RMngruemsrs=";
      name = "mxs_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mxs/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_arm926ej-s";
  feeds = import ./../../../packages/arm_arm926ej-s.nix;
}
