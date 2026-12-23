{ config, ... }:
{
  flake.modules.nixos.ssh = {
    services.openssh = {
      enable = true;
      openFirewall = false;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 22 ];
    users.users.${config.user}.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINgP0BFI+h8vNSGDvyaL0CI3ULXr1ZEPZywRK/r79+5s leo@legion"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO1L/jHPaaA4WUfkt2juPHsskKIw2bpWmJ4M55A53TuR leo@pc"
    ];
    programs.ssh = {
      startAgent = true;
      enableAskPassword = true;
      extraConfig = ''
        Host nas ${config.nas}
          User root
          IdentityFile ~/.ssh/nas
          IdentitiesOnly yes
          AddKeysToAgent confirm
          ControlMaster auto
          ControlPath ~/.ssh/cm-%C
          ControlPersist 10m
        Host *
          AddKeysToAgent yes
      '';
      knownHosts = {
        nas = {
          hostNames = [
            "nas"
            config.nas
          ];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAII2UYM1qDrRKft+G6VBhxMeyrmw3vskRFUj5F+l88c1O";
        };
        server = {
          hostNames = [
            "server"
            "100.125.41.118"
          ];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICBHjLsTqAyKteTSPF+Ws5noHMTGfIdOdz4f4OI4jq+s";
        };
        github = {
          hostNames = [ "github.com" ];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl";
        };
        gitlab = {
          hostNames = [ "gitlab.com" ];
          publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAfuCHKVTjquxvt6CM6tdG4SLp1Btn/nOeHHE5UOzRdf";
        };
      };
    };
  };
}
