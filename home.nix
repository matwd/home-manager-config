{ config, pkgs, ... }:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "mateusz";
  home.homeDirectory = "/home/mateusz";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.11"; # Please read the comment before changing.

  nixpkgs.config = {
    allowUnfreePredicate = (pkg: true);
    allowUnfree = true;
  };

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "$HOME/desktop";
      download = "$HOME/downloads";

      documents = "$HOME/media/documents";
      templates = "$HOME/media/templates";
      music = "$HOME/media/music";
      videos = "$HOME/media/videos";
      pictures = "$HOME/media/pictures";

      publicShare = null;
    };
  };

  # Packages in user environment
  home.packages = with pkgs; [
    # programming
    android-studio
    python3
    gcc

    # cybersecurity
    metasploit
    ghidra

    # terminal tools
    exiftool
    file
    wl-clipboard
    fzf

    # desktop apps
    vesktop
    qutebrowser
    libreoffice-qt6
    vlc
    kdePackages.kate
    kdePackages.kdeconnect-kde
    kdePackages.yakuake

    # # You can also create simple shell scripts directly inside your
    # # configuration. For example, this adds a command 'my-hello' to your
    # # environment:
    # (pkgs.writeShellScriptBin "my-hello" ''
    #   echo "Hello, ${config.home.username}!"
    # '')
  ] ++ (with pkgs.nerd-fonts; [
    bigblue-terminal
    fira-code
    fira-mono
    inconsolata
    iosevka
    iosevka-term
    jetbrains-mono
    mononoki
    roboto-mono
    shure-tech-mono
  ]);
  home.shell.enableBashIntegration = true;

  programs.git = {
    enable = true;
    settings.user = {
      userName = "Mateusz Wojda";
      userEmail = "wojdamateusz098@gmail.com";
    };
  };

  programs.eza = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.bash = {
    enable = true;
    bashrcExtra = ''
      shopt -s autocd
    '';
  };

  programs.readline = {
    extraConfig = ''
      set completion-ignore-case On
    '';
  };

  home.shellAliases = {
    ".."     = "cd ..";
    "..."    = "cd ../..";
    "...."   = "cd ../../..";
    "....."  = "cd ../../../..";
    "......" = "cd ../../../../..";
    "l"   = "eza -l --icons=auto --no-permissions                       --no-time --no-user  --no-filesize";
    "ll"  = "eza -l --icons=auto --no-permissions -o --git --git-repos  --no-time            --no-filesize";
    "la"  = "eza -l --icons=auto --no-permissions -o --git --git-repos  --no-time            --no-filesize -A";
    "lll" = "eza -l --icons=auto --no-permissions -o --git --git-repos  --time-style=long-iso -a";
    "tree" = "eza -T";
  };

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
  };

  # Home Manager can also manage your environment variables through
  # 'home.sessionVariables'. These will be explicitly sourced when using a
  # shell provided by Home Manager. If you don't want to manage your shell
  # through Home Manager then you have to manually source 'hm-session-vars.sh'
  # located at either
  #
  #  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
  #
  # or
  #
  #  /etc/profiles/per-user/mateusz/etc/profile.d/hm-session-vars.sh
  #
  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
