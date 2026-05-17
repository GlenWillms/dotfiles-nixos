{ pkgs, lib, isDarwin ? false, ... }: {
  imports = [
    ./programs/git.nix
    ./programs/zsh.nix
    ./programs/tmux.nix
    ./programs/bat.nix
    ./programs/ssh.nix
    ./programs/k9s.nix
    ./programs/lazygit.nix
  ];

  home.username = if isDarwin then "officeglen" else "glen";
  home.homeDirectory = if isDarwin then "/Users/officeglen" else "/home/glen";

  home.packages = with pkgs; [
    fzf
    zoxide
    neofetch
    gh
    git-lfs
    kubectl
    kubernetes-helm
    terraform
    ansible
    k9s
    lazygit
    neovim
  ] ++ lib.optionals (!isDarwin) [
    docker
    docker-compose
  ];

  # Powerlevel10k prompt config
  home.file.".p10k.zsh".source = ./files/p10k.zsh;

  # Neovim config (LazyVim — managed by lazy.nvim, not nixvim)
  home.file.".config/nvim" = {
    source = ./files/nvim;
    recursive = true;
  };

  # 1Password SSH agent config (macOS only in practice; included on all for portability)
  home.file.".config/1Password/ssh/agent.toml".source = ./files/1password-agent.toml;

  # Network detection script for SSH ProxyJump (platform-aware ping flags)
  home.file.".ssh/network_detect_home.sh" = {
    source = if isDarwin
      then ./files/network_detect_home_macos.sh
      else ./files/network_detect_home_linux.sh;
    executable = true;
  };

  home.stateVersion = "24.11";
}
