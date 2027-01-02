{
  # Агент polkit: без него графические программы (GNOME Disks, Nautilus и т.п.)
  # не могут спросить пароль. Noctalia объединяет все *.toml из своего каталога,
  # поэтому ваш config.toml и настройки из GUI не затрагиваются.
  xdg.configFile."noctalia/nixos.toml".text = ''
    [shell]
    polkit_agent = true
  '';

  programs = {
    noctalia.enable = true;
    kitty = {
      enable = true;
      settings = {
        font_family = "JetBrainsMono Nerd Font";
        font_size = 12;
      };
    };
    fish.enable = true;
    firefox.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
