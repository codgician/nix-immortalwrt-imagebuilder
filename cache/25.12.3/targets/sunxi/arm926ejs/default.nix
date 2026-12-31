# 25.12.3 sunxi/arm926ejs
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/";
  sha256sums = {
    hash = "sha256-ze+s2D3QI9BJ6+/uLq4NIBNUgiFyVRd48f3GcBvnlf0=";
    name = "sunxi_arm926ejs-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/sha256sums";
  };
  imagebuilder = {
    sha256 = "deaa339d9c12486bcd2b24b35e94d324d81637d5e643823bb08317e0f81c27ec";
    filename = "immortalwrt-imagebuilder-25.12.3-sunxi-arm926ejs.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-G/SLg5zBYAcoHmb2HjLpVCZDKhOTsj2Z85gbToUWFfo=";
    name = "sunxi_arm926ejs-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_arm926ej-s";
    linux_kernel = {
      release = "1";
      vermagic = "fb11dc2afacac4af65ecc879f3f282d3";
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
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "luci-app-cpufreq"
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-fb11dc2afacac4af65ecc879f3f282d3";
    profiles = {
      licheepi_licheepi-nano = {
        device_packages = [ "kmod-rtc-sunxi" ];
      };
      "sourceparts_popstick-v1.1" = {
        device_packages = [ "kmod-rtc-sunxi" ];
      };
    };
  };
  kmods."6.12.122-1-fb11dc2afacac4af65ecc879f3f282d3" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/kmods/6.12.122-1-fb11dc2afacac4af65ecc879f3f282d3/";
    sourceInfo = {
      hash = "sha256-bllkFaE9Dxb5EiOmFqciimNWWNr0KhrDM4R4oClVzdU=";
      name = "kmods-sunxi_arm926ejs-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/kmods/6.12.122-1-fb11dc2afacac4af65ecc879f3f282d3/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/packages/";
    sourceInfo = {
      hash = "sha256-mogJ6Fkqj5CsE6BYDGJSZAFlsr+YFIsXxmhbx4jclas=";
      name = "sunxi_arm926ejs-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/arm926ejs/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_arm926ej-s";
  feeds = import ./../../../packages/arm_arm926ej-s.nix;
}
