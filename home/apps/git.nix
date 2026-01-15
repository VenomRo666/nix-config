{ ... }:

{
  programs.git = {
    enable = true;

    signing = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBr0x2Gzl1cNUjmsQdoNnTATZypJjmlatcC+hgYYK5ie";
      signByDefault = true;
      format = "ssh";
    };

    settings = {
      user = {
        name = "Rodrigo Hernández";
        email = "rodrigo15_4088@hotmail.com";
      };

      core = {
        autocrlf = "input";
        filemode = false;
        eol = "lf";
      };

      push = {
        default = "simple";
        autoSetupRemote = true;
      };

      init = {
        defaultBranch = "main";
      };

      alias = {
        undo = "reset --soft HEAD^";
      };
    };
  };

  # delta: syntax-highlighted diffs
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      line-numbers = true;
    };
  };
}
