# 25.12.3 apm821xx/sata
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/";
  sha256sums = {
    hash = "sha256-NLc5gleG+FZf74f2cZxklYkegcdXYPtUkRzuSN7Pf3M=";
    name = "apm821xx_sata-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/sha256sums";
  };
  imagebuilder = {
    sha256 = "883b0046150a59fac569daed4266e1b130b39ccd02ad263d39bf5bba217e8caa";
    filename = "immortalwrt-imagebuilder-25.12.3-apm821xx-sata.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-xtXT9L2QIZ+9Zy5+hxQDr5ul9qR2COTu5f7Pks2rxpA=";
    name = "apm821xx_sata-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_464fp";
    linux_kernel = {
      release = "1";
      vermagic = "f109423d0bc9e96bcefcae9e4c6c8556";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "badblocks"
      "base-files"
      "block-mount"
      "block-mount"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dropbear"
      "e2fsprogs"
      "f2fsck"
      "fdisk"
      "fstools"
      "kmod-dm"
      "kmod-gpio-button-hotplug"
      "kmod-hw-crypto-4xx"
      "kmod-hwmon-drivetemp"
      "kmod-i2c-core"
      "kmod-leds-gpio"
      "kmod-md-mod"
      "kmod-nf-nathelper"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "lsblk"
      "luci"
      "mdadm"
      "mkf2fs"
      "mtd"
      "netifd"
      "partx-utils"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-f109423d0bc9e96bcefcae9e4c6c8556";
    profiles = {
      wd_mybooklive = {
        device_packages = [
          "kmod-usb-dwc2"
          "kmod-ata-dwc"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb-storage"
          "kmod-fs-vfat"
          "wpad-openssl"
        ];
      };
    };
  };
  kmods."6.12.122-1-f109423d0bc9e96bcefcae9e4c6c8556" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/kmods/6.12.122-1-f109423d0bc9e96bcefcae9e4c6c8556/";
    sourceInfo = {
      hash = "sha256-qdfyqFP8/5VORCp+iiA1jKon2g+bYnQvUuX1ApG8ZsA=";
      name = "kmods-apm821xx_sata-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/kmods/6.12.122-1-f109423d0bc9e96bcefcae9e4c6c8556/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/packages/";
    sourceInfo = {
      hash = "sha256-z+StMfoaVmnFtDvM/jZXaBhZmmCltm18s6nw/S/LwDM=";
      name = "apm821xx_sata-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/apm821xx/sata/packages/packages.adb";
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
