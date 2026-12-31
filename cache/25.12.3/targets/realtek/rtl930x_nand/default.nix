# 25.12.3 realtek/rtl930x_nand
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/";
  sha256sums = {
    hash = "sha256-m8L8JBKLE779g8c1rH9wB4tM23BvNGD05co3VzpAlhs=";
    name = "realtek_rtl930x_nand-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/sha256sums";
  };
  imagebuilder = {
    sha256 = "441c2cc53745140ea564abcd6b738c3304f073117a9e7737c519ab5f8981b24a";
    filename = "immortalwrt-imagebuilder-25.12.3-realtek-rtl930x_nand.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-vVg8ejnxQ8+9XjbWezrA3BnlfGrk185ojaNiGxVMPQU=";
    name = "realtek_rtl930x_nand-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "ea9f6ca4ee97455ae05807d5d4240412";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dropbear"
      "ethtool"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-nf-nathelper"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "mtd"
      "netifd"
      "odhcp6c"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-ea9f6ca4ee97455ae05807d5d4240412";
    profiles = {
      linksys_lgs328c = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-ea9f6ca4ee97455ae05807d5d4240412" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/kmods/6.12.122-1-ea9f6ca4ee97455ae05807d5d4240412/";
    sourceInfo = {
      hash = "sha256-MFVNF+VrORkoJZpdMvaI2MZm86LowE1ZYGkGcIcoe/Y=";
      name = "kmods-realtek_rtl930x_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/kmods/6.12.122-1-ea9f6ca4ee97455ae05807d5d4240412/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/packages/";
    sourceInfo = {
      hash = "sha256-qTs2HW1yvGwjh1XeJqfi00/XNf9uqOo/9QJgczG50gU=";
      name = "realtek_rtl930x_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x_nand/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips_24kc";
  feeds = import ./../../../packages/mips_24kc.nix;
}
