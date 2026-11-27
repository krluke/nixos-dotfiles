{ pkgs, ... }:
{
  # LazyVim manages ~/.config/nvim imperatively (lazy.nvim bootstrap).
  # Do NOT use programs.neovim.enable here — it would overwrite
  # ~/.config/nvim/init.lua with a Home Manager symlink and break LazyVim.
  # Install Neovim as a plain package plus LazyVim's recommended CLI deps.
  home.packages = with pkgs; [
    neovim
    git
    gcc
    gnumake
    ripgrep
    fd
    fzf
    lazygit
    wl-clipboard
    nodejs
    unzip
    tree-sitter
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  programs.zsh.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };
}
