# 25.12.3 at91/sama5
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/";
  sha256sums = {
    hash = "sha256-kEGa3Dtu4/R07i1XsoqY6Cp2FPACMye+s/iqgJ3ONEA=";
    name = "at91_sama5-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/sha256sums";
  };
  imagebuilder = {
    sha256 = "a035cbf56088869d04300a4b200b8aa55bf57a7616f95692406a7298e55d8066";
    filename = "immortalwrt-imagebuilder-25.12.3-at91-sama5.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-BWFlhvSyw83/1Gu2isUejUgtoqxYw79eAyUFKXmFziE=";
    name = "at91_sama5-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a5_vfpv4";
    linux_kernel = {
      release = "1";
      vermagic = "19537db9208000b1b0a82bc6710cd4e2";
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
      "kmod-at91-udc"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb-gadget-eth"
      "kmod-usb-ohci"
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
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-19537db9208000b1b0a82bc6710cd4e2";
    profiles = {
      microchip_sama5d2-icp = {
        device_packages = [ ];
      };
      microchip_sama5d2-ptc-ek = {
        device_packages = [ ];
      };
      microchip_sama5d2-xplained = {
        device_packages = [ ];
      };
      microchip_sama5d27-som1-ek = {
        device_packages = [ ];
      };
      microchip_sama5d27-wlsom1-ek = {
        device_packages = [ ];
      };
      microchip_sama5d3-xplained = {
        device_packages = [ ];
      };
      microchip_sama5d4-xplained = {
        device_packages = [ ];
      };
    };
  };
  kmods."6.12.122-1-19537db9208000b1b0a82bc6710cd4e2" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/kmods/6.12.122-1-19537db9208000b1b0a82bc6710cd4e2/";
    sourceInfo = {
      hash = "sha256-qD3qFG5U15oiwJA1oL5FB0U8BLpgtSz79KAiNSk2zQk=";
      name = "kmods-at91_sama5-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/kmods/6.12.122-1-19537db9208000b1b0a82bc6710cd4e2/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/packages/";
    sourceInfo = {
      hash = "sha256-P70Q16CIqPd/eXOA7AqTBPoDp65glcyakNLMH6rUjLk=";
      name = "at91_sama5-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/at91/sama5/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a5_vfpv4";
  feeds = import ./../../../packages/arm_cortex-a5_vfpv4.nix;
}
