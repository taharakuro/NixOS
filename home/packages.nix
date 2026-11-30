{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    # CLI (раньше лежали в systemPackages)
    fastfetch
    btop
    tree
    ripgrep
    fd
    ffmpeg

    # окружение рабочего стола
    wl-clipboard
    grim
    slurp
    nautilus
    pavucontrol
    networkmanagerapplet
    fuzzel
    mako
    noctalia

    # приложения
    telegram-desktop
    discord
    spotify
    vlc
    mpvpaper
    loupe
    papers
    file-roller
    gnome-text-editor
    fragments
    libreoffice

    # игры и Wine
    mangohud
    xdelta
    wineWow64Packages.waylandFull
    winetricks
    distrobox
    inputs.hytale-launcher.packages.${pkgs.stdenv.hostPlatform.system}.default
    vintagestory
    prismlauncher
    olympus
    inputs.bedrock-on-linux.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
