{ pkgs, config, ... }:
let
  homeDir = config.home.homeDirectory;
  symlink = config.lib.file.mkOutOfStoreSymlink;
in
{
  home.packages = with pkgs; [
    kitty
    nerd-fonts.jetbrains-mono
  ];

  home.file.".config/kitty" = {
    source = symlink "${homeDir}/NixOS/modules/programs/terminal/kitty/kitty/";
    recursive = true;
  };
}
