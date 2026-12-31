# 25.12.3 realtek/rtl931x_nand
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/";
  sha256sums = {
    hash = "sha256-TDNjzRK/qwZUNGAfS36ZzHygB1IPXWwMiUJDYImplbY=";
    name = "realtek_rtl931x_nand-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/sha256sums";
  };
  imagebuilder = {
    sha256 = "fd7ed6207a20c2a71a66f2aa894b68e465f81c4801ae6280d3d1484c03dc4e29";
    filename = "immortalwrt-imagebuilder-25.12.3-realtek-rtl931x_nand.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Zl6Ea6x2eDM8qU6Iv9nJzVqBpQ/CEKrphXtpwOcU2J0=";
    name = "realtek_rtl931x_nand-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "5a604e83b3175fb85ebdfaeb753ac10b";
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
    kmods_target = "6.12.122-1-5a604e83b3175fb85ebdfaeb753ac10b";
    profiles = {
      linksys_lgs352c = {
        device_packages = [ "kmod-hwmon-lm63" ];
      };
    };
  };
  kmods."6.12.122-1-5a604e83b3175fb85ebdfaeb753ac10b" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/kmods/6.12.122-1-5a604e83b3175fb85ebdfaeb753ac10b/";
    sourceInfo = {
      hash = "sha256-L+KI4V41gDxanJxgRG491xK6SNHjJgyRGF7sKxyeug8=";
      name = "kmods-realtek_rtl931x_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/kmods/6.12.122-1-5a604e83b3175fb85ebdfaeb753ac10b/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/packages/";
    sourceInfo = {
      hash = "sha256-HbI22/WoQNK1WzrdSc/4SRBDSZFKE2P3VdhvwaAwEh4=";
      name = "realtek_rtl931x_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl931x_nand/packages/packages.adb";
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
