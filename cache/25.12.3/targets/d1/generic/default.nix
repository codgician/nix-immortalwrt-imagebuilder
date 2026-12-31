# 25.12.3 d1/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/";
  sha256sums = {
    hash = "sha256-yCPq6tGWRfSg15hqwZVfYO/v+DctP1wJB0YnvLFJghU=";
    name = "d1_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "e8e336bf35373648b07433033f2bb4fddb3f72198464bb7137bc2274f97ba2d6";
    filename = "immortalwrt-imagebuilder-25.12.3-d1-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-wW40xm0NKJu1suclwwV18MjKhuNOa4QhtgHY7l63rdA=";
    name = "d1_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "1f54deeb14e39e68f935509285fca4cd";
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
      "f2fsck"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-1f54deeb14e39e68f935509285fca4cd";
    profiles = {
      "100ask_dongshan-nezha-stu" = {
        device_packages = [ ];
      };
      allwinner_d1-nezha = {
        device_packages = [ "kmod-gpio-pcf857x" ];
      };
      sipeed_lichee-rv-dock = {
        device_packages = [
          "kmod-rtw88-8723ds"
          "wpad-openssl"
        ];
      };
      widora_mangopi-mq-pro = {
        device_packages = [
          "kmod-rtw88-8723ds"
          "wpad-openssl"
        ];
      };
    };
  };
  kmods."6.12.122-1-1f54deeb14e39e68f935509285fca4cd" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/kmods/6.12.122-1-1f54deeb14e39e68f935509285fca4cd/";
    sourceInfo = {
      hash = "sha256-6GMrL0QruBaFXlHkgFyM73huqQR7C8qScS1P6x7lQyY=";
      name = "kmods-d1_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/kmods/6.12.122-1-1f54deeb14e39e68f935509285fca4cd/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/packages/";
    sourceInfo = {
      hash = "sha256-8blprFRy/6xhJUpr9w5UfzQhaTARKP5UqmOeksEBhEs=";
      name = "d1_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/d1/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
