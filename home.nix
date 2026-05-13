{ config, pkgs, ... }:

{
  home.username = "zoeren";
  home.homeDirectory = "/home/zoeren";
  home.stateVersion = "25.11"; 

  xdg.configFile."nvim".source = ./nvim;

  # Import files from the current configuration directory into the Nix store,
  # and create symbolic links pointing to those store files in the Home directory.

  # home.file.".config/i3/wallpaper.jpg".source = ./wallpaper.jpg;

  # Import the scripts directory into the Nix store,
  # and recursively generate symbolic links in the Home directory pointing to the files in the store.
  # home.file.".config/i3/scripts" = {
  #   source = ./scripts;
  #   recursive = true;   # link recursively
  #   executable = true;  # make all files executable
  # };

  # encode the file content in nix configuration file directly
  # home.file.".xxx".text = ''
  #     xxx
  # '';

  # set cursor size and dpi for 4k monitor
  #xresources.properties = {
  #  "Xcursor.size" = 16;
  #  "Xft.dpi" = 172;
  #};

  # Packages that should be installed to the user profile.
  home.packages = with pkgs; [
    curl
    wget

#    python3
#    uv
#    python3Packages.pynvim
#    python3Packages.python-lsp-server
 
    nerd-fonts.jetbrains-mono
    lazygit
    tmux
 
    # archives
    zip
    unzip
 
    # nix related
    #
    # it provides the command `nom` works just like `nix`
    # with more details log output
    nix-output-monitor
  ];

  # Set zsh as shell
  home.sessionVariables = {
    SHELL = "${pkgs.zsh}/bin/zsh";
  };

  # Start nix provided zsh from bash
  home.file.".bashrc".text = ''
    exec zsh
  '';

  programs.home-manager.enable = true;
 
  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      export EDITOR=nvim
    '';
  };

  # basic configuration of git, please change to your own
  programs.git = {
    enable = true;
    settings.user.name = "Sören Spindler";
    settings.user.email = "soeren.s89@googlemail.com";
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;

    viAlias = true;
    vimAlias = true;

    withPython3 = false;
    withRuby = false;

    extraPackages = with pkgs; [
      ripgrep
      fd
      fzf

      lua5_1
      luarocks

      # LSP basics
      nil               # nix
      lua-language-server

      # optional but useful
      gcc
    ];
  };
}
