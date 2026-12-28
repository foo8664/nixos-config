{ config, lib, pkgs, ... }:

let
  tmux-sessionizer = pkgs.stdenvNoCC.mkDerivation {
    pname = "tmux-sessionizer";
    version = "0.1.0";

    src = pkgs.fetchFromGitHub {
      hash  = "sha256-4QGlq/cLbed7AZhQ3R1yH+44gmgp9gSzbiQft8X5NwU=";
      rev   = "7edf8211e36368c29ffc0d2c6d5d2d350b4d729b";
      repo  = "tmux-sessionizer";
      owner = "theprimeagen";
    };

    nativeBuildInputs = [ pkgs.makeWrapper ];

    installPhase = ''
      install -Dm755 tmux-sessionizer $out/bin/tmux-sessionizer
      wrapProgram $out/bin/tmux-sessionizer \
        --prefix PATH : ${lib.makeBinPath (with pkgs; [
          tmux fzf findutils coreutils gnugrep gnused procps bash
        ])}
    '';
  };
in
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
    xxd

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
