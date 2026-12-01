{ pkgs, ... }:
{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Johannes Steinmetzer";
        #email = varies
      };

      init.defaultBranch = "main";
      merge.conflictStyle = "zdiff3";
      diff.colorMoved = "default";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;

    options = {
      navigate = true;
      line-numbers = true;
      side-by-side = false;
      hyperlinks = true;
      syntax-theme = "Dracula";
      file-decoration-style = "none";
      hunk-header-decoration-style = "yellow box";
    };
  };

  programs.bash.shellAliases = {
    gs = "git status";
    gd = "git diff";
    gca = "git commit --all";
    glo = "git log --oneline";
  };

  programs.lazygit = {
    enable = true;
    enableBashIntegration = true;
  };
}
