{ ... }: {
  programs.bat = {
    enable = true;
    config = {
      theme = "Catppuccin Mocha";
      italic-text = "always";
      paging = "auto";
    };
    themes = {
      "Catppuccin Mocha" = builtins.readFile ../files/catppuccin-mocha.tmTheme;
    };
  };
}
