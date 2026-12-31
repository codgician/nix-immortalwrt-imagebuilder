# 25.12.3 stm32/stm32mp1
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/";
  sha256sums = {
    hash = "sha256-ZeEJ0SGaHotNJB6pb7FH/Y/KxccwN/ZC9kEd3cPkfRI=";
    name = "stm32_stm32mp1-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/sha256sums";
  };
  imagebuilder = {
    sha256 = "935bdd26908c4fb64b6cd18e3bb4baa7db79f58b165f1d17d2b242d366a54a05";
    filename = "immortalwrt-imagebuilder-25.12.3-stm32-stm32mp1.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-RGYanOJH+lFSPf/KgsV93lV0X0+ShjeYeSva7ktLXR4=";
    name = "stm32_stm32mp1-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "b8d1d015bbcff09ffdf14edbd832bfc9";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "block-mount"
      "blockdev"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-b8d1d015bbcff09ffdf14edbd832bfc9";
    profiles = {
      stm32mp135f-dk = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-openssl"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
      stm32mp157c-dk2 = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-openssl"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
      stm32mp157c-dk2-scmi = {
        device_packages = [
          "kmod-brcmfmac"
          "murata-firmware-43430-sdio"
          "murata-nvram-43430-sdio"
          "wpad-basic-openssl"
          "kmod-phy-stm32-usbphyc"
          "kmod-usb2"
          "kmod-usb-storage"
          "kmod-usb-ledtrig-usbport"
          "-mtd"
        ];
      };
    };
  };
  kmods."6.12.122-1-b8d1d015bbcff09ffdf14edbd832bfc9" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/kmods/6.12.122-1-b8d1d015bbcff09ffdf14edbd832bfc9/";
    sourceInfo = {
      hash = "sha256-0OpaxYsyErEfMfbbU7XGgmJDYfJXjKfW/qQiAAeXvEM=";
      name = "kmods-stm32_stm32mp1-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/kmods/6.12.122-1-b8d1d015bbcff09ffdf14edbd832bfc9/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/packages/";
    sourceInfo = {
      hash = "sha256-o19PO2GIIpyeRYzy4gG+JUKfyrRN602vBOy5Hp9k79k=";
      name = "stm32_stm32mp1-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/stm32/stm32mp1/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_neon-vfpv4.nix;
}
