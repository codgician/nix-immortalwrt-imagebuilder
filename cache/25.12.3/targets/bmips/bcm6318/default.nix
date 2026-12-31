# 25.12.3 bmips/bcm6318
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/";
  sha256sums = {
    hash = "sha256-EXlZQ/Cpqg6My0gHCl0e6FMIQljo9Aj6yPyvFUXpkQk=";
    name = "bmips_bcm6318-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/sha256sums";
  };
  imagebuilder = {
    sha256 = "08db4c931d35f9509d9ed448a60d912755f9b7e65a6ef65006a05826e9f2b5ab";
    filename = "immortalwrt-imagebuilder-25.12.3-bmips-bcm6318.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-z3LMqRQsC5WDLaORCONmilmyTDQyLm4LXPFEJg9S8RM=";
    name = "bmips_bcm6318-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "51dab9956e57fd63dbac306ce367515f";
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
    kmods_target = "6.12.122-1-51dab9956e57fd63dbac306ce367515f";
    profiles = {
      comtrend_ar-5315u = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-openssl"
          "broadcom-43217-sprom"
          "kmod-leds-bcm6328"
        ];
      };
      tp-link_td-w8968-v3 = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-openssl"
          "broadcom-43217-sprom"
          "kmod-leds-bcm6328"
        ];
      };
    };
  };
  kmods."6.12.122-1-51dab9956e57fd63dbac306ce367515f" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/kmods/6.12.122-1-51dab9956e57fd63dbac306ce367515f/";
    sourceInfo = {
      hash = "sha256-q2Iozq1BhkABBq1hTaYCbmaW5SGlpveMRNOkh4+cMLA=";
      name = "kmods-bmips_bcm6318-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/kmods/6.12.122-1-51dab9956e57fd63dbac306ce367515f/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/packages/";
    sourceInfo = {
      hash = "sha256-Tgfb9dyDSZB43kVYf94Pk+Kp2LiNfdqzOQmOVyiaDU8=";
      name = "bmips_bcm6318-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6318/packages/packages.adb";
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
