# 25.12.3 layerscape/armv7
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/";
  sha256sums = {
    hash = "sha256-nQDt5ML6U7YIsaYxneoudX196X1pZ7XACElNl4Si9ow=";
    name = "layerscape_armv7-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/sha256sums";
  };
  imagebuilder = {
    sha256 = "74b589c11c54ca363ee2ee0eeb4624a955b94198f8c784ad640d75e0a0ac739b";
    filename = "immortalwrt-imagebuilder-25.12.3-layerscape-armv7.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-DXGb3l4vFazam1ZXKL09g1CVai3f+SWgfmXH8h71uKk=";
    name = "layerscape_armv7-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a7_neon-vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "a322d48003ec9fed077d6e08b3759323";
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
      "e2fsprogs"
      "firewall4"
      "fstools"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb-dwc3"
      "kmod-usb-storage"
      "kmod-usb3"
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
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-a322d48003ec9fed077d6e08b3759323";
    profiles = {
      fsl_ls1021a-iot-sdboot = {
        device_packages = [ ];
      };
      fsl_ls1021a-twr = {
        device_packages = [ ];
      };
      fsl_ls1021a-twr-sdboot = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-a322d48003ec9fed077d6e08b3759323" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/kmods/6.12.122-1-a322d48003ec9fed077d6e08b3759323/";
    sourceInfo = {
      hash = "sha256-SqjOkMUuVK/jeozQ6hXvF4hqH/xUWZBxomfzR93a1FI=";
      name = "kmods-layerscape_armv7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/kmods/6.12.122-1-a322d48003ec9fed077d6e08b3759323/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/packages/";
    sourceInfo = {
      hash = "sha256-RIGsvWqb63S8QqkzZI7gmePgu2o1Uz81j2bkdLt62OA=";
      name = "layerscape_armv7-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/layerscape/armv7/packages/packages.adb";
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
