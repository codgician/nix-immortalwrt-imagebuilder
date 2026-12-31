# 25.12.3 sifiveu/generic
{
  baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/";
  sha256sums = {
    hash = "sha256-PxASDxqS+3yDZLlQwPnCT4kfJCQFHf5HcbVtFQfHiMA=";
    name = "sifiveu_generic-sha256sums";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/sha256sums";
  };
  imagebuilder = {
    sha256 = "eed04e0a7ec95939ce71b2e9a1c23bcaa3cc2a96a78a63cceb6cf9112c67eb5e";
    filename = "immortalwrt-imagebuilder-25.12.3-sifiveu-generic.Linux-x86_64.tar.zst";
  };
  profiles.sourceInfo = {
    hash = "sha256-b7SViMctrZaquJgnjRWCsHwbiO3lqPAgCBWD+5Jegx4=";
    name = "sifiveu_generic-profiles.json";
    url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/profiles.json";
  };
  profiles.extract = {
    arch_packages = "riscv64_generic";
    linux_kernel = {
      release = "1";
      vermagic = "cd794592177d553e9c0539e86fb4cfd8";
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
    kmods_target = "6.12.122-1-cd794592177d553e9c0539e86fb4cfd8";
    profiles = {
      sifive_unleashed = {
        device_packages = [ ];
      };
      sifive_unmatched = {
        device_packages = [
          "kmod-eeprom-at24"
          "kmod-hwmon-lm90"
        ];
      };
    };
  };
  kmods."6.12.122-1-cd794592177d553e9c0539e86fb4cfd8" = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/kmods/6.12.122-1-cd794592177d553e9c0539e86fb4cfd8/";
    sourceInfo = {
      hash = "sha256-pCvFK8KMNsyMPtrl/yIFJhRRjFLVvFy8PaxD2MijxYk=";
      name = "kmods-sifiveu_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/kmods/6.12.122-1-cd794592177d553e9c0539e86fb4cfd8/packages.adb";
    };
    packages =
      let
        p = ./kmods.nix;
      in
      if builtins.pathExists p then import p else null;
  };
  corePackages = {
    baseUrl = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/packages/";
    sourceInfo = {
      hash = "sha256-2eVOilagsU6pxueGVw4VlGlp5ERvq5BjPNPqDoWt/fA=";
      name = "sifiveu_generic-packages.adb";
      url = "https://downloads.immortalwrt.org/releases/25.12.3/targets/sifiveu/generic/packages/packages.adb";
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
