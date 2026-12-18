{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Docs
    man-pages
    man-pages-posix

    # Workflow
    alacritty
    neovim
    vimgolf
    tree-sitter
    tmux
    git
    gnupg
    pinentry-curses

    # C
    gcc
    gdb
    binutils
    gnumake
    autoconf
    valgrind
    qemu # RISC-V/other archs

    # rust
    rustc
    rustfmt
    rust-analyzer
    cargo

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
    typst
    marktext
  ];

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
