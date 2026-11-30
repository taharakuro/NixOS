{ pkgs, ... }:

{
  hardware.graphics.enable32Bit = true; # нужно Steam / Proton для 32-битных игр

  programs = {
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
    gamescope.enable = true;
    gamemode.enable = true;
  };
}
