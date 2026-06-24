{ config, pkgs, ... }:

{
  imports = [
    ./apps/firefox.nix
  ];

  home.username = "eljay";
  home.homeDirectory = "/home/eljay";
  home.stateVersion = "26.05";
  # home.file.".config/hypr".source = ./config/hypr;
  # home.file.".config/waybar".source = ./config/waybar;
  # home.file.".config/kitty".source = ./config/kitty;
  # home.file.".config/tmux/tmux.conf".source = ./config/tmux/tmux.conf;
  # home.file.".config/nvim/init.lua".source = ./config/nvim/init.lua;
  # home.file.".config/fastfetch".source = ./config/fastfetch;
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ls = "ls -al";
      bw-ssh-agent = "export SSH_AUTH_SOCK=/home/$USER/.var/app/com.bitwarden.desktop/data/.bitwarden-ssh-agent.sock";
    };

    history.size = 10000;
    history.ignoreAllDups = true;
    history.path = "$HOME/.zsh_history";
    history.ignorePatterns = ["rm *" "pkill *" "cp *"];

    # profileExtra = ''
    #   if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
    #     exec start-hyprland
    #   fi
    # '';

    # oh-my-zsh = {
    #   enable = true;
    #   plugins = [
    #     "git"
    #   ];
    # };

    #plugins = [
    #  {
    #    name = "powerlevel10k";
    #    src = pkgs.zsh-powerlevel10k;
    #    file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
    #  }
      # {
      #   name = "powerlevel10k-config";
      #   src = ./p10k-config;
      #   file = "p10k.zsh";
      # }
   # ];
  };
  programs.vscodium = {
    enable = true;
    package = pkgs.vscodium;
  #  profiles.default.extensions = with pkgs.vscode-extensions; [
  #    dracula-theme.theme-dracula
  #    vscodevim.vim
  #    yzhang.markdown-all-in-one
  #  ];
  };
}
