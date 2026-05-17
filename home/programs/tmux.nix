{ pkgs, ... }: {
  programs.tmux = {
    enable = true;
    prefix = "C-b";
    escapeTime = 500;
    historyLimit = 10000;
    baseIndex = 1;
    mouse = true;
    terminal = "tmux-256color";

    plugins = with pkgs.tmuxPlugins; [
      sensible
      {
        plugin = catppuccin;
        extraConfig = ''
          set -g @catppuccin_flavor "mocha"
          set -g @catppuccin_window_status_style "rounded"
        '';
      }
      vim-tmux-navigator
      resurrect
    ];

    extraConfig = ''
      # Pane navigation
      bind Left select-pane -L
      bind Down select-pane -D
      bind Up select-pane -U
      bind Right select-pane -R

      # Status bar
      set -g status-position bottom
      set -g status-interval 1
      set -g status-left-length 100
      set -g status-right-length 100
      set -g status-left "#{E:@catppuccin_status_session}"
      set -g status-right "#{E:@catppuccin_status_host}#{E:@catppuccin_status_date_time}"
      set -g status-style bg=default
      set -g pane-base-index 1
    '';
  };
}
