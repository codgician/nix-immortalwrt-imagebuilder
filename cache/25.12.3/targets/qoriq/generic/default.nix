# 25.12.3 qoriq/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/";
  sha256sums = {
    hash = "sha256-Dmk0z6oRuGDQ3X/2EOfVwvZMugxIFbmi312izrPeGg4=";
    name = "qoriq_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "bf011ef9bb73d30a74fb32d70f897248b36fede9d7a953d952e37010bff2043f";
    filename = "immortalwrt-imagebuilder-25.12.3-qoriq-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-omrz3g5QjYCNI/YjeJ06WyH7dsVavGDRm6UCoW6p3L0=";
    name = "qoriq_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc64_e5500";
    linux_kernel = {
      release = "1";
      vermagic = "89e6966cf8b4df3658da8d15cf588f0c";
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-89e6966cf8b4df3658da8d15cf588f0c";
    profiles = {
      fsl_T4240RDB = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-gpio-button-hotplug"
          "kmod-hwmon-w83793"
          "kmod-leds-gpio"
          "kmod-ptp-qoriq"
          "kmod-rtc-ds1374"
        ];
      };
      watchguard_firebox-m300 = {
        device_packages = [
          "kmod-gpio-button-hotplug"
          "kmod-hwmon-w83793"
          "kmod-leds-gpio"
          "kmod-ptp-qoriq"
          "kmod-rtc-rs5c372a"
          "kmod-tpm-i2c-atmel"
          "kmod-dsa-mv88e6xxx"
        ];
      };
    };
  };
  kmods."6.12.122-1-89e6966cf8b4df3658da8d15cf588f0c" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/kmods/6.12.122-1-89e6966cf8b4df3658da8d15cf588f0c/";
    sourceInfo = {
      hash = "sha256-5yUYKycS6Q26Ke2GbrXzoDFO/i37V8xz2UWgNWNYRzA=";
      name = "kmods-qoriq_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/kmods/6.12.122-1-89e6966cf8b4df3658da8d15cf588f0c/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/packages/";
    sourceInfo = {
      hash = "sha256-t8cYojMF7Q02iFE6D4N3LMY2/ptBnrgLfjHOQTY+Boc=";
      name = "qoriq_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/qoriq/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc64_e5500";
  feeds = import ./../../../packages/powerpc64_e5500.nix;
}
