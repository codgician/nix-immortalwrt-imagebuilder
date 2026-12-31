# 25.12.3 at91/sama7
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/";
  sha256sums = {
    hash = "sha256-MDFu8QrAdhdD/TSMKLqd/lRayfuNbdxU+jglDlUKWG0=";
    name = "at91_sama7-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/sha256sums";
  };
  imagebuilder = {
    sha256 = "2b51d2726ba33d75638f59e407aac208b2c7db06a93c796c31d3fe23ce199c0d";
    filename = "immortalwrt-imagebuilder-25.12.3-at91-sama7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-i8SzIti0PeL3uNW2p6kP4EM1Mk/NOehbcmBR2ZAkSqs=";
    name = "at91_sama7-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "52613d7fb4cab963ea5be91ae2fd8712";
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
    kmods_target = "6.12.122-1-52613d7fb4cab963ea5be91ae2fd8712";
    profiles = {
      microchip_sama7g5-ek = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-52613d7fb4cab963ea5be91ae2fd8712" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/kmods/6.12.122-1-52613d7fb4cab963ea5be91ae2fd8712/";
    sourceInfo = {
      hash = "sha256-BPqhXTKVw1RCy6CVSNNQwjvvEHA+jgov+x9/Sn5Bt98=";
      name = "kmods-at91_sama7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/kmods/6.12.122-1-52613d7fb4cab963ea5be91ae2fd8712/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/packages/";
    sourceInfo = {
      hash = "sha256-cG5DK91mMX7Fuqlp16hAWKszb/t52SrzSuBTDiKjtPY=";
      name = "at91_sama7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama7/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a7_vfpv4";
  feeds = import ./../../../packages/arm_cortex-a7_vfpv4.nix;
}
