{ config, pkgs, inputs, system, ... }:
{
  ids.gids.nixbld = 350;
  system.defaults.dock = {
    persistent-apps = [
      "/Applications/Fantastical.app"
      "/Applications/Things3.app"
      "/Applications/Helium.app"
      "/Applications/Ivory.app"
      "/Applications/Ghostty.app"
    ];
  };

  environment.systemPackages = with pkgs; [
    bun
    kubecolor
    kubectl
    kubernetes-helm
    mas
    nixd
    nil
    talosctl
    lazygit
  ] ++ [ 
    inputs.herdr.packages.${system}.default
    inputs.concord.packages.${system}.default
  ];

  environment.variables.CONSUL_HTTP_ADDR = "https://synapse.signal.ws";

  homebrew = {
    brews = [
      "incus"
      "consul-enterprise"
    ];
    casks = [
      "helium-browser"
      "little-snitch"
      "mullvad-vpn"
      "tinycast"
      "secretive"
      "tableplus"
      "zed"
      "hiddenbar"
    ];

    masApps = {};
  };

  programs.fish.interactiveShellInit = ''
    alias discord concord
  '';
}
