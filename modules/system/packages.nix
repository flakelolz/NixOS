{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    gh
    ripgrep
    lazygit
    fd
    fzf
    tldr
    eza
    jq

    unzip
    wl-clipboard
  ];

  fonts.packages = with pkgs.nerd-fonts; [
    jetbrains-mono
    symbols-only
  ];
}
