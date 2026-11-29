{ config, lib, ... }:
let
  cfg = config.modules.colorschemes;
in
lib.utils.mkColorschemeModule config "catppuccin" {
  colorschemes.catppuccin = {
    enable = true;
    settings = {
      flavour = lib.mkIf (cfg.variant != null) cfg.variant;
      transparent_background = cfg.transparent;
    };
  };
}
