{ pkgs, ... }:

{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    # package не задаём: для adwaita-dark Home Manager сам ставит и adwaita-qt (Qt5),
    # и adwaita-qt6 — с одним pkgs.adwaita-qt Qt6-приложения остаются без стиля
    style.name = "adwaita-dark";
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    # тёмный режим для GTK3 и GTK4 (для GTK4 — через gtk-interface-color-scheme)
    colorScheme = "dark";
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };
}
