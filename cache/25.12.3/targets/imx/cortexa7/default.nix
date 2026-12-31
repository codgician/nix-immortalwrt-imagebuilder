# 25.12.3 imx/cortexa7
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/";
  sha256sums = {
    hash = "sha256-VeOf2vtGBhd9Z3nB6nxKOn0ZilwcAN0oMdZeYrvVtG4=";
    name = "imx_cortexa7-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/sha256sums";
  };
  imagebuilder = {
    sha256 = "d5b37d4d25c35cac4f16018858580dadfc874c5e574daacfb30762a7a34a79d9";
    filename = "immortalwrt-imagebuilder-25.12.3-imx-cortexa7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-sNBLWddQn0nEQTOIufpKAWGIhQxw94oPLHO73jm6abg=";
    name = "imx_cortexa7-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "a7426046c88de8c29a5eec3cb1d4add0";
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
    kmods_target = "6.12.122-1-a7426046c88de8c29a5eec3cb1d4add0";
    profiles = {
      technexion_imx7d-pico-pi = {
        device_packages = [
          "kmod-sound-core"
          "kmod-sound-soc-imx"
          "kmod-sound-soc-imx-sgtl5000"
          "kmod-can"
          "kmod-can-flexcan"
          "kmod-can-raw"
          "kmod-leds-gpio"
          "kmod-input-touchscreen-edt-ft5x06"
          "kmod-usb-hid"
          "kmod-btsdio"
          "kmod-brcmfmac"
          "brcmfmac-firmware-4339-sdio"
          "cypress-nvram-4339-sdio"
        ];
      };
    };
  };
  kmods."6.12.122-1-a7426046c88de8c29a5eec3cb1d4add0" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/kmods/6.12.122-1-a7426046c88de8c29a5eec3cb1d4add0/";
    sourceInfo = {
      hash = "sha256-LiZWXWfqEufwfEjKQ1H5/QIe1Uhjhf6NFUyze0kFh/U=";
      name = "kmods-imx_cortexa7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/kmods/6.12.122-1-a7426046c88de8c29a5eec3cb1d4add0/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/packages/";
    sourceInfo = {
      hash = "sha256-XBA6tNzLoWhojEW5EBxDgwm2/sWRVeKr/DRt6HwPnFg=";
      name = "imx_cortexa7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/imx/cortexa7/packages/packages.adb";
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
