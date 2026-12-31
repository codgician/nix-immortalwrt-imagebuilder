# 25.12.3 microchipsw/lan969x
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/";
  sha256sums = {
    hash = "sha256-Ro7PUkYrFH8BK/aOnx/SNJw7fyoY7KiXta9fA5OhttQ=";
    name = "microchipsw_lan969x-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/sha256sums";
  };
  imagebuilder = {
    sha256 = "dad4350d8ce67dcb5c2b14fe40143bccfa9196c116dd3a6fa4815f50ec8a7cc6";
    filename = "immortalwrt-imagebuilder-25.12.3-microchipsw-lan969x.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-/0yMnhqSYygY4EaQMWEM4FpPsc++AbU9fYPkchg6dP4=";
    name = "microchipsw_lan969x-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "d1af827b64396338af6f45862724e94f";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "block-mount"
      "ca-bundle"
      "dcb"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "e2fsprogs"
      "ethtool-full"
      "f2fs-tools"
      "firewall4"
      "fstools"
      "ip-bridge"
      "kmod-fs-ext4"
      "kmod-fs-f2fs"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-phy-micrel"
      "kmod-sfp"
      "kmod-sparx5-switch"
      "kmod-usb-dwc3"
      "kmod-usb3"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "losetup"
      "luci"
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
    kmods_target = "6.12.122-1-d1af827b64396338af6f45862724e94f";
    profiles = {
      microchip_ev23x71a = {
        device_packages = [ "kmod-i2c-mux-gpio" ];
      };
      novarq_tactical-1000 = {
        device_packages = [
          "kmod-i2c-mux-gpio"
          "kmod-gpio-pwm"
          "kmod-hwmon-pwmfan"
          "kmod-hwmon-gpiofan"
          "kmod-rtc-ds1307"
          "kmod-hwmon-lm75"
        ];
      };
    };
  };
  kmods."6.12.122-1-d1af827b64396338af6f45862724e94f" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/kmods/6.12.122-1-d1af827b64396338af6f45862724e94f/";
    sourceInfo = {
      hash = "sha256-nzyLzQVJ3kqOUpltPfRTL4DGJH7wLkEJJCI8jGFEYVI=";
      name = "kmods-microchipsw_lan969x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/kmods/6.12.122-1-d1af827b64396338af6f45862724e94f/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/packages/";
    sourceInfo = {
      hash = "sha256-D8ghmosp0q/19TjprXlR8RLeUOJzOQpj73CRF1+ymUc=";
      name = "microchipsw_lan969x-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/microchipsw/lan969x/packages/packages.adb";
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
