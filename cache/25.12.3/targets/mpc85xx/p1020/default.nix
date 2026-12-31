# 25.12.3 mpc85xx/p1020
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/";
  sha256sums = {
    hash = "sha256-QNa3oToDp37S4c+ouH0frC4OGOa2yi+D7f5cZfX0/KE=";
    name = "mpc85xx_p1020-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/sha256sums";
  };
  imagebuilder = {
    sha256 = "12bd2297efb73e9d860a34ebcb32113ef527b5c547896c1b98f20551d8241db7";
    filename = "immortalwrt-imagebuilder-25.12.3-mpc85xx-p1020.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-LozGCu3wuSqn6bNaWZ/iLo/UV03EL6PE5GA1fkHTN+c=";
    name = "mpc85xx_p1020-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "2df1e6457ea0a168f72638d42438b4a5";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "automount"
      "base-files"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "firewall4"
      "fstools"
      "kmod-ath9k"
      "kmod-crypto-hw-talitos"
      "kmod-gpio-button-hotplug"
      "kmod-leds-gpio"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb2"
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
      "wpad-openssl"
    ];
    kmods_target = "6.12.122-1-2df1e6457ea0a168f72638d42438b4a5";
    profiles = {
      aerohive_hiveap-330 = {
        device_packages = [
          "kmod-tpm-i2c-atmel"
          "kmod-hwmon-lm70"
        ];
      };
      enterasys_ws-ap3710i = {
        device_packages = [ ];
      };
      extreme-networks_ws-ap3825i = {
        device_packages = [
          "kmod-ath10k-ct"
          "ath10k-firmware-qca988x-ct"
        ];
      };
      hpe_msm460 = {
        device_packages = [ ];
      };
      ocedo_panda = {
        device_packages = [ "kmod-rtc-ds1307" ];
      };
    };
  };
  kmods."6.12.122-1-2df1e6457ea0a168f72638d42438b4a5" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/kmods/6.12.122-1-2df1e6457ea0a168f72638d42438b4a5/";
    sourceInfo = {
      hash = "sha256-xhj3nNFYmbw2f4cEGWnYEXLOq4kNk4Y9C4LBkdp+Zzk=";
      name = "kmods-mpc85xx_p1020-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/kmods/6.12.122-1-2df1e6457ea0a168f72638d42438b4a5/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/packages/";
    sourceInfo = {
      hash = "sha256-mVyd2BRpBe74HTqVed1eZbOIlDAMuitkiPXsXSqS2mE=";
      name = "mpc85xx_p1020-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1020/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "powerpc_8548";
  feeds = import ./../../../packages/powerpc_8548.nix;
}
