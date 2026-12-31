# 25.12.3 bmips/bcm6358
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/";
  sha256sums = {
    hash = "sha256-fp50DdqbEehKTwCPefV3C4enUdCBEmhdeV7C0K60e1o=";
    name = "bmips_bcm6358-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/sha256sums";
  };
  imagebuilder = {
    sha256 = "c34fa3105b274d08b0da06901a643cba94703b1d19ecd2329fbdd3824b09c724";
    filename = "immortalwrt-imagebuilder-25.12.3-bmips-bcm6358.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-0sD/dlCLKCt1LzAjtCTTX2sUBVc4nXRSIx13MxT7bYI=";
    name = "bmips_bcm6358-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "d43a3f80c6f51dcf4bec00c20b904957";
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
      "ethtool"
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
    kmods_target = "6.12.122-1-d43a3f80c6f51dcf4bec00c20b904957";
    profiles = {
      huawei_hg553 = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-openssl"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-a = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-ath9k"
          "kmod-owl-loader"
          "wpad-basic-openssl"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-b = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-ath9k"
          "kmod-owl-loader"
          "wpad-basic-openssl"
          "kmod-leds-gpio"
        ];
      };
      huawei_hg556a-c = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-rt2800-pci"
          "wpad-basic-openssl"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-d43a3f80c6f51dcf4bec00c20b904957" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/kmods/6.12.122-1-d43a3f80c6f51dcf4bec00c20b904957/";
    sourceInfo = {
      hash = "sha256-3h180/iZWyooC2Nks5n3KCkNNDdVrIYw56K7cjJeVww=";
      name = "kmods-bmips_bcm6358-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/kmods/6.12.122-1-d43a3f80c6f51dcf4bec00c20b904957/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/packages/";
    sourceInfo = {
      hash = "sha256-8M7p6EYJohD/N/A+BM2oLUSDoxDf8IabZQJGNn5Zr40=";
      name = "bmips_bcm6358-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6358/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mips_mips32";
  feeds = import ./../../../packages/mips_mips32.nix;
}
