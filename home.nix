{ config, pkgs, ... }:

{
  imports = [
    ./apps/firefox.nix
  ];

  home.username = "eljay";
  home.homeDirectory = "/home/eljay";
  home.stateVersion = "26.05";
#   home.file.".config/hypr".source = ./config/hypr;
#   home.file.".config/waybar".source = ./config/waybar;
#   home.file.".config/kitty".source = ./config/kitty;
#   home.file.".config/tmux/tmux.conf".source = ./config/tmux/tmux.conf;
#   home.file.".config/nvim/init.lua".source = ./config/nvim/init.lua;
#   home.file.".config/fastfetch".source = ./config/fastfetch;
  programs.zsh = {
    enable = true;
    shellAliases = {
    #   btw = "echo I use NixOS, btw";
      bw-ssh-agent = "export SSH_AUTH_SOCK=/home/$USER/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock";
    };
    # profileExtra = ''
    #   if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
    #     exec start-hyprland
    #   fi
    # '';
  };
}
