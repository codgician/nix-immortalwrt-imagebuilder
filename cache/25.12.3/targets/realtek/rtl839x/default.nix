# 25.12.3 realtek/rtl839x
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/";
  sha256sums = {
    hash = "sha256-pAgUJ7FVQTzIRvfXFTrE2REsKX1YvHEAOvLKnurmqrI=";
    name = "realtek_rtl839x-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/sha256sums";
  };
  imagebuilder = {
    sha256 = "4f925a76e4ad15890c46064ac43e75e2bb376c24d206b3c6aa2a8bc71fd47c34";
    filename = "immortalwrt-imagebuilder-25.12.3-realtek-rtl839x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-SOHSas+BFHQJf1b8UYNMpgh3CebEMdlht0ov3aguftE=";
    name = "realtek_rtl839x-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "d28456c3f1b53d30fd721c1bb8a9ad56";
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
    kmods_target = "6.12.122-1-d28456c3f1b53d30fd721c1bb8a9ad56";
    profiles = {
      d-link_dgs-1210-52 = {
        device_packages = [ ];
      };
      hpe_1920-48g = {
        device_packages = [ ];
      };
      hpe_1920-48g-poe = {
        device_packages = [
          "realtek-poe"
          "kmod-hwmon-gpiofan"
        ];
      };
      netgear_gs750e = {
        device_packages = [ ];
      };
      panasonic_m48eg-pn28480k = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-hwmon-lm75"
          "kmod-i2c-mux-pca954x"
          "kmod-thermal"
        ];
      };
      tplink_sg2452p-v4 = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-hwmon-tps23861"
        ];
      };
      zyxel_gs1900-48-a1 = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-d28456c3f1b53d30fd721c1bb8a9ad56" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/kmods/6.12.122-1-d28456c3f1b53d30fd721c1bb8a9ad56/";
    sourceInfo = {
      hash = "sha256-LxNhGdhhk0WLyadSamsJCJ5hCveVcNPAOOJKAJ/Ra0w=";
      name = "kmods-realtek_rtl839x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/kmods/6.12.122-1-d28456c3f1b53d30fd721c1bb8a9ad56/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/packages/";
    sourceInfo = {
      hash = "sha256-jiFLIn6Gdfew37ESkpPY31fRpJWWITZI4BGXTmiAQkg=";
      name = "realtek_rtl839x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl839x/packages/packages.adb";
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
