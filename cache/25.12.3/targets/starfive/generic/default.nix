# 25.12.3 starfive/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/";
  sha256sums = {
    hash = "sha256-w44fUZ4Pjr/Xd+nFhI9ZYs3XID9DH3n37W6qCDCFJbA=";
    name = "starfive_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "443b98d9fd2057e0e5b86712ce7c448a5b917202a539c755e2c31935176213fe";
    filename = "immortalwrt-imagebuilder-25.12.3-starfive-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-rcFfqs31dRe4Dslumv4Vtf9T0eX7xAYk4eSX/HXjRes=";
    name = "starfive_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "2f5f63bc2bacaf098f5360f095f0c77b";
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
    kmods_target = "6.12.122-1-2f5f63bc2bacaf098f5360f095f0c77b";
    profiles = {
      beaglev-starlight = {
        device_packages = [ ];
      };
      visionfive-v1 = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-brcmfmac"
          "cypress-firmware-43430-sdio"
          "wpad-openssl"
        ];
      };
      "visionfive2-v1.2a" = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
      "visionfive2-v1.3b" = {
        device_packages = [ "kmod-eeprom-at24" ];
      };
    };
  };
  kmods."6.12.122-1-2f5f63bc2bacaf098f5360f095f0c77b" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/kmods/6.12.122-1-2f5f63bc2bacaf098f5360f095f0c77b/";
    sourceInfo = {
      hash = "sha256-rfnHJ4lKaHSU03c2IZsN75uc55VI5FXEWxbotQ6Naz0=";
      name = "kmods-starfive_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/kmods/6.12.122-1-2f5f63bc2bacaf098f5360f095f0c77b/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/packages/";
    sourceInfo = {
      hash = "sha256-5nEWKLhiKBNnolPOeQbL6W2C0henZXndLqqDuamvMYM=";
      name = "starfive_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/starfive/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "riscv64_generic";
  feeds = import ./../../../packages/riscv64_generic.nix;
}
