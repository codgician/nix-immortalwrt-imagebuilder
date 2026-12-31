# 25.12.3 zynq/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/";
  sha256sums = {
    hash = "sha256-dqD5kzTfHFsVlyOgMLm0n7bv53afi1zjoRuoRlvAxp0=";
    name = "zynq_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "b99a5b3669e7f6c6a0ebec0d262fe776ff8e8deae67c2d27e735117c52e22f24";
    filename = "immortalwrt-imagebuilder-25.12.3-zynq-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-biy/u3jS5ERz3ypv48Jp7l+0rSArBA3mCBuCkPmkn08=";
    name = "zynq_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "arm_cortex-a9_neon";
    linux_kernel = {
      release = "1";
      vermagic = "5bdacf1b82c838d4e671ca339e0a4042";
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
      "kmod-fs-msdos"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-usb-storage"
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
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uboot-envtools"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-5bdacf1b82c838d4e671ca339e0a4042";
    profiles = {
      avnet_zynq-zed = {
        device_packages = [ ];
      };
      digilent_zynq-zybo = {
        device_packages = [ ];
      };
      digilent_zynq-zybo-z7 = {
        device_packages = [ ];
      };
      xlnx_zynq-zc702 = {
        device_packages = [
          "kmod-can"
          "kmod-can-xilinx-can"
        ];
      };
    };
  };
  kmods."6.12.122-1-5bdacf1b82c838d4e671ca339e0a4042" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/kmods/6.12.122-1-5bdacf1b82c838d4e671ca339e0a4042/";
    sourceInfo = {
      hash = "sha256-E0T7Y2UI6zmIN5fXBUngctDKCishUV1crALSnn8b00g=";
      name = "kmods-zynq_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/kmods/6.12.122-1-5bdacf1b82c838d4e671ca339e0a4042/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/packages/";
    sourceInfo = {
      hash = "sha256-66Vpwm/0xWPbvarOaCk2FTPhk8mXWz/4gbxv9ZfYmS4=";
      name = "zynq_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/zynq/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "arm_cortex-a9_neon";
  feeds = import ./../../../packages/arm_cortex-a9_neon.nix;
}
