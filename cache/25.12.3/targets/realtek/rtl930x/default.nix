# 25.12.3 realtek/rtl930x
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/";
  sha256sums = {
    hash = "sha256-w6CQVWHf64BJ3rxbBYtbCTTBnQSFDs1kLc65bravwYk=";
    name = "realtek_rtl930x-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/sha256sums";
  };
  imagebuilder = {
    sha256 = "a08881290ad3f98b33d60cf9cb26f2968e579bc4c25ba061ecaca892a373cb39";
    filename = "immortalwrt-imagebuilder-25.12.3-realtek-rtl930x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-2tAHuQxM3cANjmHbr76FQBm3akTCilwVKTms+kNK/dE=";
    name = "realtek_rtl930x-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_24kc";
    linux_kernel = {
      release = "1";
      vermagic = "a30996da19e84bf16d73a90ab837c1c9";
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
    kmods_target = "6.12.122-1-a30996da19e84bf16d73a90ab837c1c9";
    profiles = {
      hasivo_s1100w-8xgt-se = {
        device_packages = [ ];
      };
      plasmacloud_mcx3 = {
        device_packages = [ "poemgr" ];
      };
      plasmacloud_psx10 = {
        device_packages = [ "poemgr" ];
      };
      plasmacloud_psx8 = {
        device_packages = [ "poemgr" ];
      };
      tplink_tl-st1008f-v2 = {
        device_packages = [ "kmod-gpio-pca953x" ];
      };
      vimin_vm-s100-0800ms = {
        device_packages = [ ];
      };
      xikestor_sks8300-8x = {
        device_packages = [ ];
      };
      xikestor_sks8310-8x = {
        device_packages = [ ];
      };
      zyxel_xgs1010-12-a1 = {
        device_packages = [ ];
      };
      zyxel_xgs1210-12-a1 = {
        device_packages = [ ];
      };
      zyxel_xgs1210-12-b1 = {
        device_packages = [ ];
      };
      zyxel_xgs1250-12-a1 = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-thermal"
        ];
      };
      zyxel_xgs1250-12-b1 = {
        device_packages = [
          "kmod-hwmon-gpiofan"
          "kmod-thermal"
        ];
      };
    };
  };
  kmods."6.12.122-1-a30996da19e84bf16d73a90ab837c1c9" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/kmods/6.12.122-1-a30996da19e84bf16d73a90ab837c1c9/";
    sourceInfo = {
      hash = "sha256-CwlskbLXRTAsc2iA4t2PAJvjeOJpt5q6VahK61P/qi0=";
      name = "kmods-realtek_rtl930x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/kmods/6.12.122-1-a30996da19e84bf16d73a90ab837c1c9/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/packages/";
    sourceInfo = {
      hash = "sha256-c0ecxD8+/x0kidMQQ7JfVsh0bGk69SqeYWY56v701fI=";
      name = "realtek_rtl930x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/realtek/rtl930x/packages/packages.adb";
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
