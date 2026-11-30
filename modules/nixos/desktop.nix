{ pkgs, ... }:

{
  programs = {
    niri.enable = true;
    dconf.enable = true;
    gnome-disks.enable = true; # gnome-disk-utility
  };

  security.polkit.enable = true;

  services = {
    udisks2.enable = true; # монтирование дисков из nautilus/gnome-disks
    gvfs.enable = true; # нужен nautilus'у (home/packages.nix) для корзины/MTP/сетевых шар

    displayManager.noctalia-greeter = {
      enable = true;
      # модуль сам выставляет settings.cursor.{theme,path}; path должен вести в
      # <пакет>/share/icons, а не в корень пакета, как было раньше
      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
      };
      settings.cursor.size = 12;
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ]; # portal-gnome уже добавляет programs.niri
  };

  # TODO: проверить, нужен ли ещё этот костыль — убрать, пересобрать и посмотреть,
  # не пропали ли настройки GTK/dconf в приложениях без обёртки.
  environment.sessionVariables.XDG_DATA_DIRS = [
    "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}"
    "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
  ];

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    xdg-user-dirs
    xdg-user-dirs-gtk
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    font-awesome
    fira-code
  ];
}
