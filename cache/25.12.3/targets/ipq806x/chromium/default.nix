# 25.12.3 ipq806x/chromium
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/";
  sha256sums = {
    hash = "sha256-jXmh34cVRD6tszJlEPiXCVzk3amo6gEw2DLLWtxLWmQ=";
    name = "ipq806x_chromium-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/sha256sums";
  };
  imagebuilder = {
    sha256 = "17af65966de09be4c8ad3f8850e73b4641b6cb17a309df3d284d187e1117b2a3";
    filename = "immortalwrt-imagebuilder-25.12.3-ipq806x-chromium.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-hIMOsFFyiCJT9hn4CXPZEox5RBwcOz4rdArA8uDSccc=";
    name = "ipq806x_chromium-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a15_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "44c6ab7c14e66f4a9d1240b687ff1d76";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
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
      "kmod-ata-ahci"
      "kmod-ata-ahci-platform"
      "kmod-ath10k-ct"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-phy-qcom-ipq806x-usb"
      "kmod-usb-dwc3-qcom"
      "kmod-usb-ledtrig-usbport"
      "kmod-usb-ohci"
      "kmod-usb2"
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
    kmods_target = "6.12.122-1-44c6ab7c14e66f4a9d1240b687ff1d76";
    profiles = {
      asus_onhub = {
        device_packages = [
          "ath10k-firmware-qca988x-ct"
          "e2fsprogs"
          "kmod-fs-ext4"
          "losetup"
          "partx-utils"
          "mkf2fs"
          "kmod-fs-f2fs"
          "ucode"
          "kmod-google-firmware"
          "kmod-tpm-i2c-infineon"
          "kmod-sound-soc-ipq8064-storm"
          "kmod-usb-storage"
          "kmod-ramoops"
        ];
      };
      tplink_onhub = {
        device_packages = [
          "ath10k-firmware-qca988x-ct"
          "e2fsprogs"
          "kmod-fs-ext4"
          "losetup"
          "partx-utils"
          "mkf2fs"
          "kmod-fs-f2fs"
          "ucode"
          "kmod-google-firmware"
          "kmod-tpm-i2c-infineon"
          "kmod-sound-soc-ipq8064-storm"
          "kmod-usb-storage"
          "kmod-ramoops"
        ];
      };
    };
  };
  kmods."6.12.122-1-44c6ab7c14e66f4a9d1240b687ff1d76" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/kmods/6.12.122-1-44c6ab7c14e66f4a9d1240b687ff1d76/";
    sourceInfo = {
      hash = "sha256-O22AnfZD2wT1InqXs+BBA1c3OmtPjPFU+jvCXLLcUcU=";
      name = "kmods-ipq806x_chromium-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/kmods/6.12.122-1-44c6ab7c14e66f4a9d1240b687ff1d76/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/packages/";
    sourceInfo = {
      hash = "sha256-1nsp6nZAuo0sVN/qdMZ3VVjaY/1nTdLwIcB3LUVIDfQ=";
      name = "ipq806x_chromium-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ipq806x/chromium/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a15_neon-vfpv4";
  feeds = import ./../../../packages/arm_cortex-a15_neon-vfpv4.nix;
}
