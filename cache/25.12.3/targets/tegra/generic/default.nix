# 25.12.3 tegra/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/";
  sha256sums = {
    hash = "sha256-/hr5C4uuMJBcRLEtc6IucemMaZ/19OKMp+j9ZLEpGT0=";
    name = "tegra_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "63471dd5b4a52ce75413bf884e3e8eb935ccc8ceb45fa3920d6dadbea8ec2788";
    filename = "immortalwrt-imagebuilder-25.12.3-tegra-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-6P0iAqZ+RHvaCUyu5JrJZDWhf+RESa6PZ23KRV8E0Oc=";
    name = "tegra_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_vfpv3-d16";
    linux_kernel = {
      release = "1";
      vermagic = "db020e82ca342642748ee07ff874c2bc";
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
    kmods_target = "6.12.122-1-db020e82ca342642748ee07ff874c2bc";
    profiles = {
      compulab_trimslice = {
        device_packages = [
          "kmod-leds-gpio"
          "kmod-r8169"
          "kmod-rt2800-usb"
          "kmod-rtc-em3027"
          "kmod-usb-hid"
          "kmod-usb-storage"
          "wpad-openssl"
        ];
      };
    };
  };
  kmods."6.12.122-1-db020e82ca342642748ee07ff874c2bc" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/kmods/6.12.122-1-db020e82ca342642748ee07ff874c2bc/";
    sourceInfo = {
      hash = "sha256-69a+odr6MFju6bg/Y5FNdv9YTo4iXKyZyrdgw8zk938=";
      name = "kmods-tegra_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/kmods/6.12.122-1-db020e82ca342642748ee07ff874c2bc/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/packages/";
    sourceInfo = {
      hash = "sha256-a3ahRnzANUr4SSe+hUoDyNzO632StXSaXGEdb2kmMNU=";
      name = "tegra_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/tegra/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a9_vfpv3-d16";
  feeds = import ./../../../packages/arm_cortex-a9_vfpv3-d16.nix;
}
