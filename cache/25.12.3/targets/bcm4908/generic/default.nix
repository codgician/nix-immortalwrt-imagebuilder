# 25.12.3 bcm4908/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/";
  sha256sums = {
    hash = "sha256-40RVmt2VJPQnFW/mr1SUOozToFPfAFE5ugMekMBOr50=";
    name = "bcm4908_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "7dfe73c34dc2ec1fb91a65e11c61b28ed187413c612a4ea39db8cac62587ad86";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm4908-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-mZCNjXvxps5H+FDgFhoY6Dz7Y6UPLLYQgfvne2OjJ38=";
    name = "bcm4908_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "aarch64_cortex-a53";
    linux_kernel = {
      release = "1";
      vermagic = "b4d8d23f55b305309a60c3c66b472a10";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "base-files"
      "bcm4908img"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "fdt-utils"
      "firewall4"
      "fstools"
      "kmod-gpio-button-hotplug"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb-ledtrig-usbport"
      "kmod-usb-ohci"
      "kmod-usb2"
      "kmod-usb3"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-b4d8d23f55b305309a60c3c66b472a10";
    profiles = {
      asus_gt-ac5300 = {
        device_packages = [ ];
      };
      netgear_r8000p = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-b4d8d23f55b305309a60c3c66b472a10" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/kmods/6.12.122-1-b4d8d23f55b305309a60c3c66b472a10/";
    sourceInfo = {
      hash = "sha256-U/C8gMWHljQv0Ia0UKKYv0zCWmxcSPhKJFYK+EZ5IbY=";
      name = "kmods-bcm4908_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/kmods/6.12.122-1-b4d8d23f55b305309a60c3c66b472a10/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/packages/";
    sourceInfo = {
      hash = "sha256-7DmwBi0e0g7YB9HVHVjrV0fga7sHUa7GWYzF6HgQ+kk=";
      name = "bcm4908_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm4908/generic/packages/packages.adb";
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
