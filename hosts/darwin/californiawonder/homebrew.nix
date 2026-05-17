{ ... }: {
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
    };
    brews = [
      "git-lfs"
      "1password-cli"
    ];
    casks = [
      "ghostty"
      "1password"
      "visual-studio-code"
      "font-jetbrains-mono"
      "warp"
    ];
  };
}
