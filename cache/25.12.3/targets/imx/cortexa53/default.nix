# 25.12.3 imx/cortexa53
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/";
  sha256sums = {
    hash = "sha256-adf1ZxyFF8LtyxEpVObIN7YYTbJWjQHyOPMGhwmth48=";
    name = "imx_cortexa53-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/sha256sums";
  };
  imagebuilder = {
    sha256 = "06f2e365c0f76193054b4b716b6d3372e645e681efb911febddb2326764b9a6b";
    filename = "immortalwrt-imagebuilder-25.12.3-imx-cortexa53.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-VGEtZ+DvQzXTvyZHGiwv7EX4DiA5aIH/4VzkFb2lEwA=";
    name = "imx_cortexa53-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "34a08fc1f763266f1a7212c3348a6f56";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "blkid"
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
    kmods_target = "6.12.122-1-34a08fc1f763266f1a7212c3348a6f56";
    profiles = {
      gateworks_venice = {
        device_packages = [
          "kmod-hwmon-gsc"
          "kmod-rtc-ds1672"
          "kmod-eeprom-at24"
          "kmod-gpio-button-hotplug"
          "kmod-leds-gpio"
          "kmod-pps-gpio"
          "kmod-lan743x"
          "kmod-sky2"
          "kmod-iio-st_accel-i2c"
          "kmod-can"
          "kmod-can-flexcan"
          "kmod-can-mcp251x"
        ];
      };
      imx8m = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-34a08fc1f763266f1a7212c3348a6f56" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/kmods/6.12.122-1-34a08fc1f763266f1a7212c3348a6f56/";
    sourceInfo = {
      hash = "sha256-6+XjheLLJuS2unu1jAkxZ7Yu7MYpYRjWjnw2MmIfuQw=";
      name = "kmods-imx_cortexa53-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/kmods/6.12.122-1-34a08fc1f763266f1a7212c3348a6f56/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/packages/";
    sourceInfo = {
      hash = "sha256-Z5a24Fs9aOhPdmw18uH0KcjL6Kh36KAgPPQZ1lY4QWg=";
      name = "imx_cortexa53-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa53/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "aarch64_cortex-a53";
  feeds = import ./../../../packages/aarch64_cortex-a53.nix;
}
