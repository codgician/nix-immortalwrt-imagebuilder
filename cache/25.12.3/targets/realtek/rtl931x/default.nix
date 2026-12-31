# 25.12.3 realtek/rtl931x
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/";
  sha256sums = {
    hash = "sha256-GbEFmHHLJgfPk/wA9SI4fqWnZGLNJx49HbWirQsfaqQ=";
    name = "realtek_rtl931x-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/sha256sums";
  };
  imagebuilder = {
    sha256 = "e65561aeeb52ff66987743170b7dc5becd339e7094e440ca4036bc4b2f8a55c8";
    filename = "immortalwrt-imagebuilder-25.12.3-realtek-rtl931x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-PqmkljLbEizy0Fzht0FLR8zv3oAwqes8qp5wd4fBJLM=";
    name = "realtek_rtl931x-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "8a42d3e96823f1933a2b8f6f933fdf87";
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
    kmods_target = "6.12.122-1-8a42d3e96823f1933a2b8f6f933fdf87";
    profiles = {
      plasmacloud_esx28 = {
        device_packages = [ "kmod-hwmon-adt7475" ];
      };
      plasmacloud_psx28 = {
        device_packages = [
          "kmod-hwmon-adt7475"
          "poemgr"
        ];
      };
    };
  };
  kmods."6.12.122-1-8a42d3e96823f1933a2b8f6f933fdf87" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/kmods/6.12.122-1-8a42d3e96823f1933a2b8f6f933fdf87/";
    sourceInfo = {
      hash = "sha256-42w+v19egESwcEjAfqsnHTjlqNmwK2ImW4Nas1HiULg=";
      name = "kmods-realtek_rtl931x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/kmods/6.12.122-1-8a42d3e96823f1933a2b8f6f933fdf87/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/packages/";
    sourceInfo = {
      hash = "sha256-ZCnzJYkLrxxRlSiaRSPYf41y3+kqK3C8DJdHD+q1oaA=";
      name = "realtek_rtl931x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x/packages/packages.adb";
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
