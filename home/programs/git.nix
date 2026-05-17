{ ... }: {
  programs.git = {
    enable = true;
    userName = "Glen Willms";
    userEmail = "79336643+GlenWillms@users.noreply.github.com";
    lfs.enable = true;
    ignores = [ ".DS_Store" ];
    extraConfig = {
      credential.helper = "!gh auth git-credential";
    };
  };
}
