# 25.12.3 apm821xx/nand
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/";
  sha256sums = {
    hash = "sha256-e1IIxAxF5lr4SNWPEdoqmi6yT034ugp7CcVGySghPbw=";
    name = "apm821xx_nand-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/sha256sums";
  };
  imagebuilder = {
    sha256 = "af49af213de44f4caaf7bfd725d0956cbd64cdd7062a9bf3b5cbd9ffcbf77bb8";
    filename = "immortalwrt-imagebuilder-25.12.3-apm821xx-nand.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-tt26yiq39GzngT3mmlS4Nd79X++gTDwK+d10m86kiaw=";
    name = "apm821xx_nand-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_464fp";
    linux_kernel = {
      release = "1";
      vermagic = "e6d35274796b7eb9aa0004f5cbfd89ca";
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
      "firewall4"
      "fstools"
      "kmod-ath9k"
      "kmod-gpio-button-hotplug"
      "kmod-hw-crypto-4xx"
      "kmod-i2c-core"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "mtd"
      "netifd"
      "nftables"
      "odhcp6c"
      "odhcpd-ipv6only"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "swconfig"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-openssl"
    ];
    kmods_target = "6.12.122-1-e6d35274796b7eb9aa0004f5cbfd89ca";
    profiles = {
      meraki_mr24 = {
        device_packages = [
          "kmod-spi-gpio"
          "-swconfig"
        ];
      };
      meraki_mx60 = {
        device_packages = [
          "kmod-spi-gpio"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb-dwc2"
          "kmod-usb-storage"
          "block-mount"
        ];
      };
      netgear_wndap620 = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
      netgear_wndap660 = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
      netgear_wndr4700 = {
        device_packages = [
          "badblocks"
          "block-mount"
          "e2fsprogs"
          "kmod-hwmon-drivetemp"
          "kmod-dm"
          "kmod-fs-ext4"
          "kmod-fs-vfat"
          "kmod-usb-ledtrig-usbport"
          "kmod-md-mod"
          "kmod-nls-cp437"
          "kmod-nls-iso8859-1"
          "kmod-nls-iso8859-15"
          "kmod-nls-utf8"
          "kmod-usb-xhci-pci-renesas"
          "kmod-usb-dwc2"
          "kmod-usb-storage"
          "partx-utils"
          "kmod-ata-dwc"
        ];
      };
    };
  };
  kmods."6.12.122-1-e6d35274796b7eb9aa0004f5cbfd89ca" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/kmods/6.12.122-1-e6d35274796b7eb9aa0004f5cbfd89ca/";
    sourceInfo = {
      hash = "sha256-TwfyBV97qBAzph4ueDUfJgERNqZ6HDUvwI3CFonS7Vs=";
      name = "kmods-apm821xx_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/kmods/6.12.122-1-e6d35274796b7eb9aa0004f5cbfd89ca/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/packages/";
    sourceInfo = {
      hash = "sha256-zT7VEAxR+yTWlQeR5ZVOrCqNurOcofj/lbU1Z8VLL7Y=";
      name = "apm821xx_nand-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/nand/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_464fp";
  feeds = import ./../../../packages/powerpc_464fp.nix;
}
