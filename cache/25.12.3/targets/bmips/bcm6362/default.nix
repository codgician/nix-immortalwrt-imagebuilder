# 25.12.3 bmips/bcm6362
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/";
  sha256sums = {
    hash = "sha256-7sLubIki2wWCkVE8xo4CBHLLttEKWWWFRK5QfBwCTwo=";
    name = "bmips_bcm6362-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/sha256sums";
  };
  imagebuilder = {
    sha256 = "1ca5f956cf869cdd64de585d69de59e782558cafa8b776a3c28e70a2fe7d441f";
    filename = "immortalwrt-imagebuilder-25.12.3-bmips-bcm6362.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-6leW8+/d/uNyLOjDQ9T3siCbEmAS3EFLYXmSjGYWy9Y=";
    name = "bmips_bcm6362-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mips_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "c26d131524432712dbebec262ba15f14";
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
    kmods_target = "6.12.122-1-c26d131524432712dbebec262ba15f14";
    profiles = {
      huawei_hg253s-v2 = {
        device_packages = [
          "nand-utils"
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-leds-bcm6328"
          "kmod-leds-gpio"
        ];
      };
      netgear_dgnd3700-v2 = {
        device_packages = [
          "nand-utils"
          "kmod-usb-ohci"
          "kmod-usb-ledtrig-usbport"
          "kmod-usb2"
          "kmod-b43"
          "wpad-basic-openssl"
          "kmod-leds-bcm6328"
          "kmod-leds-gpio"
        ];
      };
    };
  };
  kmods."6.12.122-1-c26d131524432712dbebec262ba15f14" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/kmods/6.12.122-1-c26d131524432712dbebec262ba15f14/";
    sourceInfo = {
      hash = "sha256-kd8MS9OIY49Gxc/s+/Wahns/rpMH++s+QjKNj5MH/sw=";
      name = "kmods-bmips_bcm6362-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/kmods/6.12.122-1-c26d131524432712dbebec262ba15f14/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/packages/";
    sourceInfo = {
      hash = "sha256-Zi45YdLw0+abDPBLeCE/cBHmJ541dzmlWGxUY2WsjZw=";
      name = "bmips_bcm6362-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bmips/bcm6362/packages/packages.adb";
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
