{ pkgs, lib, isDarwin ? false, ... }: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      share = true;
      ignoreSpace = true;
    };

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
      {
        name = "fzf-tab";
        src = pkgs.zsh-fzf-tab;
        file = "share/fzf-tab/fzf-tab.plugin.zsh";
      }
    ];

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "aws"
        "kubectl"
        "kubectx"
        "command-not-found"
      ];
    };

    shellAliases = {
      ls = "ls --color";
      l = "ls";
      c = "clear";
      vim = "nvim";
      vi = "nvim";
      grep = "grep --color";
      k = "kubectl";
      h = "helm";
      tf = "terraform";
      a = "ansible";
      ap = "ansible-playbook";
      cat = "bat -pp";
      ta = "tmux attach -t default 2>/dev/null || tmux new -s default";
      tn = "tmux new-session -s \"$(date +'%b-%-d@%-H:%M')\"";
      tls = "tmux list-sessions";
      whatsmyip = "curl -s https://ipinfo.io/ip";
    } // lib.optionalAttrs isDarwin {
      code = "open -a 'Visual Studio Code'";
    };

    initExtra = ''
      # Powerlevel10k instant prompt — must be near top of .zshrc
      if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
        source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
      fi

      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

      # Extra dedup options not covered by programs.zsh.history
      setopt hist_ignore_all_dups hist_save_no_dups hist_find_no_dups

      # Completion styling
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
      zstyle ':completion:*' menu no
      zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
      zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

      # 1Password SSH Agent socket
      ${if isDarwin then
        ''export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"''
      else
        ''export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"''
      }

      # Local secrets (not in repo)
      if [ -f "$HOME/.env.local" ]; then
        source "$HOME/.env.local"
      fi

      # opencode
      if [ -d "$HOME/.opencode/bin" ]; then
        export PATH="$HOME/.opencode/bin:$PATH"
      fi
    '';
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd cd" ];
  };
}
