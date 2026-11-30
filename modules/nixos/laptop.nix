# ThinkPad T14s Gen 3 (AMD): прошивки, батарея, охлаждение, питание.
{
  services = {
    # Обновления прошивок работают, только если в BIOS включено
    # "Enable Windows Update UEFI Update" (раздел Security). Известная проблема:
    # прошивка 0.1.40 у T14s Gen 3 (AMD) вызывает сбои — ArchWiki предупреждает
    # об этом прямо; если после обновления BIOS пошли странности, смотрите туда.
    fwupd.enable = true;

    # Пороги заряда батареи через нативный интерфейс thinkpad_acpi (ядро >= 5.17,
    # /sys/class/power_supply/BAT0/charge_control_{start,end}_threshold) — без
    # tp_smapi/acpi_call. 75/80 — консервативный ориентир, если ноутбук часто
    # работает от сети; подправьте под свой сценарий.
    udev.extraRules = ''
      ACTION=="add", SUBSYSTEM=="power_supply", KERNEL=="BAT0", ATTR{charge_control_start_threshold}="75", ATTR{charge_control_end_threshold}="80"
    '';

    thinkfan = {
      enable = true;
      sensors = [
        {
          type = "hwmon";
          query = "/sys/class/hwmon";
          name = "k10temp";
          indices = [ 1 ]; # Tctl
        }
      ];
      fans = [
        {
          type = "tpacpi";
          query = "/proc/acpi/ibm/fan";
        }
      ];
      levels = [
        # [уровень LOW HIGH]: вниз при T < LOW, вверх при T > HIGH.
        # LOW каждого уровня меньше HIGH предыдущего → зазор 5 °C, дёрганий нет.
        # Минимальный уровень 1: вентилятор не останавливается совсем.
        [ 1 0 50 ]
        [ 2 45 55 ]
        [ 3 50 60 ]
        [ 4 55 65 ]
        [ 5 60 70 ]
        [ 6 65 75 ]
        [ 7 70 82 ]
        [ "level disengaged" 78 255 ]
      ];
    };

    power-profiles-daemon.enable = true; # с amd-pstate это штатный вариант; не включайте вместе с tlp
    upower.enable = true;
  };
}
