# Всё, что относится именно к этой машине. Общие настройки — в modules/nixos.
{
  # hardware-configuration.nix подключается безусловно: если файл потерялся
  # или не добавлен в git, сборка упадёт сразу и явно. Раньше pathExists
  # молча пропускал его, и система собиралась без nvme/kvm-amd в initrd.
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
  ];

  networking.hostName = "nixos";

  # Версия первой установки, а не версия nixpkgs. НЕ менять при обновлении на 26.11.
  system.stateVersion = "26.05";
}
