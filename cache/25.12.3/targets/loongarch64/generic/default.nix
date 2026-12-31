# 25.12.3 loongarch64/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/";
  sha256sums = {
    hash = "sha256-YodQOV1ZsJ2lgL8WUtaAH3QXRFdLicfu3/L9mBS0/n8=";
    name = "loongarch64_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "ffd85eaa607a207fd653b5da781222273efb7a1d3a3bad08ade3299543759533";
    filename = "immortalwrt-imagebuilder-25.12.3-loongarch64-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-Xx6kSC3FyBrMIr5QZVk5scvwUwz1FVi0IC0ThVdLdwE=";
    name = "loongarch64_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "loongarch64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "fe52be4fcbb5479b0ec0c5ed20a543c4";
      version = "6.12.122";
    };
    default_packages = [
      "apk-openssl"
      "automount"
      "base-files"
      "blkid"
      "block-mount"
      "ca-bundle"
      "default-settings-chn"
      "dnsmasq-full"
      "dropbear"
      "fdisk"
      "firewall4"
      "fstools"
      "grub2-efi-loongarch64"
      "kmod-dwmac-motorcomm"
      "kmod-e1000e"
      "kmod-i40e"
      "kmod-igb"
      "kmod-igbvf"
      "kmod-igc"
      "kmod-ixgbe"
      "kmod-ixgbevf"
      "kmod-nf-nathelper"
      "kmod-nft-offload"
      "kmod-r8125"
      "kmod-r8126"
      "kmod-r8127"
      "kmod-r8168"
      "kmod-usb-net-asix"
      "kmod-usb-net-asix-ax88179"
      "kmod-usb-net-rtl8150"
      "kmod-usb-net-rtl8152-vendor"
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
      "partx-utils"
      "ppp"
      "ppp-mod-pppoe"
      "procd-ujail"
      "uci"
      "uclient-fetch"
      "urandom-seed"
      "urngd"
    ];
    kmods_target = "6.12.122-1-fe52be4fcbb5479b0ec0c5ed20a543c4";
    profiles = {
      generic = {
        device_packages = [
          "kmod-r8169"
          "kmod-drm-amdgpu"
        ];
      };
    };
  };
  kmods."6.12.122-1-fe52be4fcbb5479b0ec0c5ed20a543c4" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/kmods/6.12.122-1-fe52be4fcbb5479b0ec0c5ed20a543c4/";
    sourceInfo = {
      hash = "sha256-+to3sc9c9p/fmEYaACzOViDmmKPWGBfDqWzjs6dUDLU=";
      name = "kmods-loongarch64_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/kmods/6.12.122-1-fe52be4fcbb5479b0ec0c5ed20a543c4/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/packages/";
    sourceInfo = {
      hash = "sha256-CU9/ju31A/qwQnlnr4W/8z6dvtKNxYqHeTB3CsD9S38=";
      name = "loongarch64_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/loongarch64/generic/packages/packages.adb";
    };
    packages =
      let
        p = ./packages.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  packagesArch = "loongarch64_generic";
  feeds = import ./../../../packages/loongarch64_generic.nix;
}
