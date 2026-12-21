{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Docs
    man-pages-posix
    man-pages

    # Workflow
    tmux-sessionizer
    pinentry-curses
    tree-sitter
    alacritty
    vimgolf
    gnupg
    tmux
    git

    # C
    binutils
    autoconf
    valgrind
    gnumake
    qemu # RISC-V/other archs
    gcc
    gdb

    # rust
    rust-analyzer
    rustfmt
    cargo
    rustc

    # Python
    python3

    # Utilities I use
    silver-searcher
    libqalculate
    asciinema
    indent
    unzip
    file
    curl
    zip
    bat
    bc

    # Writing docs
    marktext
    typst
  ];

  programs.neovim = {
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;
    enable = true;
  };

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
    enableSSHSupport = true;
  };

  documentation = {
    doc.enable = true;
    dev.enable = true;
    man.enable = true;
    enable = true;
  };
}
