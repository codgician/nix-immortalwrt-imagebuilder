# 25.12.3 mpc85xx/p1010
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/";
  sha256sums = {
    hash = "sha256-rCDnDzz0JmwnnKFcagfgn+D1W5qBtlAV4fbC4YjFOuE=";
    name = "mpc85xx_p1010-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/sha256sums";
  };
  imagebuilder = {
    sha256 = "6fd8dc9afeee95ecd2c6ac3554cb99fa3a37ddb4d8c49b4ad557e22017209f42";
    filename = "immortalwrt-imagebuilder-25.12.3-mpc85xx-p1010.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-uc+MQvTXQwtId+CDAOr39cXEKk53HysOCp1C/6dOYxQ=";
    name = "mpc85xx_p1010-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/profiles.json";
  };
  profiles.extract = {
    arch_packages = "powerpc_8548";
    linux_kernel = {
      release = "1";
      vermagic = "9023a6e083ff6a8cf83872f57bd6a2c6";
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
    kmods_target = "6.12.122-1-9023a6e083ff6a8cf83872f57bd6a2c6";
    profiles = {
      aerohive_br200-wp = {
        device_packages = [ ];
      };
      enterasys_ws-ap3715i = {
        device_packages = [ ];
      };
      sophos_red-15w-rev1 = {
        device_packages = [ ];
      };
      tplink_tl-wdr4900-v1 = {
        device_packages = [ "kmod-usb-ledtrig-usbport" ];
      };
      watchguard_firebox-t10 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
        ];
      };
      watchguard_firebox-t15 = {
        device_packages = [
          "kmod-rtc-s35390a"
          "kmod-eeprom-at24"
        ];
      };
    };
  };
  kmods."6.12.122-1-9023a6e083ff6a8cf83872f57bd6a2c6" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/kmods/6.12.122-1-9023a6e083ff6a8cf83872f57bd6a2c6/";
    sourceInfo = {
      hash = "sha256-archr74mQWpfBmyCFEHA0/f8BENXc/+zC5n+2Y7P9Eo=";
      name = "kmods-mpc85xx_p1010-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/kmods/6.12.122-1-9023a6e083ff6a8cf83872f57bd6a2c6/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/packages/";
    sourceInfo = {
      hash = "sha256-Y3cbEDFhWTfJwpbINEWuEg1LV4niybYdT34423eGFpk=";
      name = "mpc85xx_p1010-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/mpc85xx/p1010/packages/packages.adb";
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
