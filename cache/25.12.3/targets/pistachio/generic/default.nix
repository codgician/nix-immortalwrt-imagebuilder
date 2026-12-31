# 25.12.3 pistachio/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/";
  sha256sums = {
    hash = "sha256-H0nJ+gdotDNDtOWM/xmEVLkQyad6kUyhnMCBl5ctw3g=";
    name = "pistachio_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "2ae5e89d2c5981d45676c9463d9b8292ce43f057a2433bc0b8eda7c91fedfa83";
    filename = "immortalwrt-imagebuilder-25.12.3-pistachio-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-cG9zE7QJo61gHh3RF4Rx6fFfDyRJfrh8vos6SXsfodI=";
    name = "pistachio_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_24kc_24kf";
    linux_kernel = {
      release = "1";
      vermagic = "ef73fbb08c67c9b7d79c07264074028a";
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
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-ef73fbb08c67c9b7d79c07264074028a";
    profiles = {
      img_creator-ci40 = {
        device_packages = [
          "kmod-tpm-i2c-infineon"
          "kmod-ca8210"
          "wpan-tools"
        ];
      };
    };
  };
  kmods."6.12.122-1-ef73fbb08c67c9b7d79c07264074028a" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/kmods/6.12.122-1-ef73fbb08c67c9b7d79c07264074028a/";
    sourceInfo = {
      hash = "sha256-qKcR1J+23S/j9kRXAw2+zaklvSoJtx1wxa7m9iyOck4=";
      name = "kmods-pistachio_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/kmods/6.12.122-1-ef73fbb08c67c9b7d79c07264074028a/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/packages/";
    sourceInfo = {
      hash = "sha256-T6JQteyg+xid5dBkPcsnkb9cpaI5UPXtQX7hKYWr8h0=";
      name = "pistachio_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/pistachio/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_24kc_24kf";
  feeds = import ./../../../packages/mipsel_24kc_24kf.nix;
}
