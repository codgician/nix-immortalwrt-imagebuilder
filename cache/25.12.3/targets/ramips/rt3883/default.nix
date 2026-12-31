# 25.12.3 ramips/rt3883
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/";
  sha256sums = {
    hash = "sha256-HseKr2Tb6/Xj1GXys8Z5wfkNeOem2hLYrvFtIcmUqxM=";
    name = "ramips_rt3883-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/sha256sums";
  };
  imagebuilder = {
    sha256 = "32aac9abc88c14bea41c64311d2cc5d206d637d3667fcda1e76eaed0c9f0b903";
    filename = "immortalwrt-imagebuilder-25.12.3-ramips-rt3883.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-dMMoGK6ZFOr1wXvOzYMYPHgqvJuvgcdStbepwmc6R3c=";
    name = "ramips_rt3883-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_74kc";
    linux_kernel = {
      release = "1";
      vermagic = "28571750e281d37b2d9324c4da1a4819";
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
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-rt2800-pci"
      "kmod-rt2800-soc"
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
      "swconfig"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-openssl"
    ];
    kmods_target = "6.12.122-1-28571750e281d37b2d9324c4da1a4819";
    profiles = {
      omnima_hpm = {
        device_packages = [
          "kmod-usb-ohci"
          "kmod-usb2"
        ];
      };
      trendnet_tew-691gr = {
        device_packages = [ ];
      };
      trendnet_tew-692gr = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-28571750e281d37b2d9324c4da1a4819" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/kmods/6.12.122-1-28571750e281d37b2d9324c4da1a4819/";
    sourceInfo = {
      hash = "sha256-sz8TimF0OLNRmWDC+PMH9TQUXsZKsjs6Xn2HkadSZpA=";
      name = "kmods-ramips_rt3883-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/kmods/6.12.122-1-28571750e281d37b2d9324c4da1a4819/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/packages/";
    sourceInfo = {
      hash = "sha256-X98ems3J5j9AAhwKIHd1kdyxAsn8R+QQjVHmr4UGv84=";
      name = "ramips_rt3883-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/ramips/rt3883/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_74kc";
  feeds = import ./../../../packages/mipsel_74kc.nix;
}
