# 25.12.3 sunxi/cortexa8
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/";
  sha256sums = {
    hash = "sha256-GVveWPHyDM3nwHEXMxcave+29XaVL7a8Ud23Pvy1P8U=";
    name = "sunxi_cortexa8-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/sha256sums";
  };
  imagebuilder = {
    sha256 = "1f9f035a18991a2685c8a0df535314de7628406aca21216ed454927ef2df73ec";
    filename = "immortalwrt-imagebuilder-25.12.3-sunxi-cortexa8.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-CSzCCEu731nHgTy+Zl9xmVJf3r9u/8vA+vqeLXjMKC8=";
    name = "sunxi_cortexa8-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a8_vfpv3";
    linux_kernel = {
      release = "1";
      vermagic = "86adb1a4b8a24e2465281b64486efb95";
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
    kmods_target = "6.12.122-1-86adb1a4b8a24e2465281b64486efb95";
    profiles = {
      cubietech_a10-cubieboard = {
        device_packages = [
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
        ];
      };
      haoyu_a10-marsboard = {
        device_packages = [
          "kmod-ata-core"
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
          "kmod-sound-core"
          "kmod-sound-soc-sunxi"
        ];
      };
      linksprite_a10-pcduino = {
        device_packages = [
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
          "kmod-rtl8192cu"
        ];
      };
      olimex_a10-olinuxino-lime = {
        device_packages = [
          "kmod-ata-sunxi"
          "kmod-sun4i-emac"
          "kmod-rtc-sunxi"
        ];
      };
      olimex_a13-olinuxino = {
        device_packages = [ "kmod-rtl8192cu" ];
      };
    };
  };
  kmods."6.12.122-1-86adb1a4b8a24e2465281b64486efb95" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/kmods/6.12.122-1-86adb1a4b8a24e2465281b64486efb95/";
    sourceInfo = {
      hash = "sha256-oRKq2IAS2YcFU5bKfBObB2tqjnQNM5zgOUh0UY2tOL8=";
      name = "kmods-sunxi_cortexa8-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/kmods/6.12.122-1-86adb1a4b8a24e2465281b64486efb95/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/packages/";
    sourceInfo = {
      hash = "sha256-j9UXPkiDD/yXrguNGCH4R8XxXqBOMIUgGtj1rpYieYY=";
      name = "sunxi_cortexa8-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sunxi/cortexa8/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a8_vfpv3";
  feeds = import ./../../../packages/arm_cortex-a8_vfpv3.nix;
}
