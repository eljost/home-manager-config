{
  pkgs,
  ...
}:
{
  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
    settings.mgr.ratio = [ 1 2 5 ];
  };
}
