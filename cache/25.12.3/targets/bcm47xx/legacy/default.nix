# 25.12.3 bcm47xx/legacy
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/";
  sha256sums = {
    hash = "sha256-So+cM2oZhi5jDcd/7bBoGVyNSFwUfUXQwP0rqki7Z08=";
    name = "bcm47xx_legacy-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/sha256sums";
  };
  imagebuilder = {
    sha256 = "b1d3accadacb8c54935fc4c4b3edc0b0c0ad192c463139232f7ad15ec4b323f7";
    filename = "immortalwrt-imagebuilder-25.12.3-bcm47xx-legacy.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-WarrReOIRgoGUmzrrYHIEmTfMW4e4LlyPFblailR+JU=";
    name = "bcm47xx_legacy-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/profiles.json";
  };
  profiles.extract = {
    arch_packages = "mipsel_mips32";
    linux_kernel = {
      release = "1";
      vermagic = "2cee0db544f13e30ebd81d99fe0ed5d7";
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
      "libc"
      "libgcc"
      "libustream-openssl"
      "logd"
      "luci"
      "mtd"
      "netifd"
      "nftables"
      "nvram"
      "odhcp6c"
      "odhcpd-ipv6only"
      "otrx"
      "ppp"
      "ppp-mod-pppoe"
      "swconfig"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
      "wpad-basic-openssl"
    ];
    kmods_target = "6.12.122-1-2cee0db544f13e30ebd81d99fe0ed5d7";
    profiles = {
      dlink_dwl-3150 = {
        device_packages = [ ];
      };
      standard = {
        device_packages = [ ];
      };
      standard-noloader-gz = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-2cee0db544f13e30ebd81d99fe0ed5d7" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/kmods/6.12.122-1-2cee0db544f13e30ebd81d99fe0ed5d7/";
    sourceInfo = {
      hash = "sha256-Vmk1UQoVSSWrF0zT0J26KfSzdijmL4iWQ3Fhe6oYV1I=";
      name = "kmods-bcm47xx_legacy-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/kmods/6.12.122-1-2cee0db544f13e30ebd81d99fe0ed5d7/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/packages/";
    sourceInfo = {
      hash = "sha256-UL2Ovh8E2IzpUlnZ32aEktHUV43lESxiR9HwRqYupMk=";
      name = "bcm47xx_legacy-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/bcm47xx/legacy/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "mipsel_mips32";
  feeds = import ./../../../packages/mipsel_mips32.nix;
}
