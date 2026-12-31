# 25.12.3 ipq40xx/chromium
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/";
  sha256sums = {
    hash = "sha256-Xyb5xoBwlDHXiVSCvKx0w43wqW2OWkwQyvPJluv9E04=";
    name = "ipq40xx_chromium-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/sha256sums";
  };
  imagebuilder = {
    sha256 = "b0732d9c529fdd74e13464da30c89f99a94a31fc21ebb919ac86a0fcfd044955";
    filename = "immortalwrt-imagebuilder-25.12.3-ipq40xx-chromium.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-ImgF9LxIDOyPXEdBrJiHJTwDBYoNpeGhw2/a8lPrK/g=";
    name = "ipq40xx_chromium-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "11cde82861bb6859901afe2c6440ee96";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "ath10k-board-qca4019"
      "ath10k-firmware-qca4019-ct"
      "autocore"
      "automount"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-ath10k-ct"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb-dwc3"
      "kmod-usb-dwc3-qcom"
      "kmod-usb3"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "luci-app-cpufreq"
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
      "wpad-openssl"
    ];
    kmods_target = "6.12.122-1-11cde82861bb6859901afe2c6440ee96";
    profiles = {
      google_wifi = {
        device_packages = [
          "partx-utils"
          "mkf2fs"
          "e2fsprogs"
          "kmod-fs-ext4"
          "kmod-fs-f2fs"
          "kmod-google-firmware"
          "kmod-ramoops"
        ];
      };
    };
  };
  kmods."6.12.122-1-11cde82861bb6859901afe2c6440ee96" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/kmods/6.12.122-1-11cde82861bb6859901afe2c6440ee96/";
    sourceInfo = {
      hash = "sha256-cHUsn+iYFETDZlulTjkDn6JrdOSYyGtvrkpyqZHDDKA=";
      name = "kmods-ipq40xx_chromium-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/kmods/6.12.122-1-11cde82861bb6859901afe2c6440ee96/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/packages/";
    sourceInfo = {
      hash = "sha256-onJNQMLRY8W7+TlFe+mL1a+I+TK2upq7zq/VKwUQYGw=";
      name = "ipq40xx_chromium-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq40xx/chromium/packages/packages.adb";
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
