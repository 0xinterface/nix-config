{ inputs, pkgs, ... }:
let
  inherit (inputs) nixpkgs;
in
{
  nixpkgs.config.allowUnfree = true;
  fonts.packages = with pkgs; [
    inter
    fira-code
    raleway
    quicksand
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.bitstream-vera-sans-mono
  ];
  environment.systemPackages = with pkgs; [
    gnupg
    age
    just
    wget
    fish
    bat
    btop
    gping
    fastfetch # fancy system + hardware info
    iperf
    sops
    yubikey-manager
    neovim
    eza
    tree
    dust # better du alternative
    ripgrep
    # zbar
    jq
    go
    rclone
    # compression
    zip
    lz4
    nodejs_24
    git
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    btrfs-progs
    dig
    e2fsprogs # badblocks
    gptfdisk
    ghostty.terminfo
    hddtemp
    htop
    molly-guard
    ncdu
    nmap
    nvme-cli
    pciutils
    powertop
    python3
    smartmontools
    wget
    xfsprogs
    iotop
    lm_sensors
    iputils
    libuuid # `uuidgen` (already pre-installed on mac)
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    _1password-cli
    ansible
    iproute2mac
    terraform
    vault
  ];
}
