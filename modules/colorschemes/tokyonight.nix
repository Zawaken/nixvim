{ config, lib, ... }:
lib.utils.mkColorschemeModule config "tokyonight" {
  colorschemes.tokyonight = {
    enable = true;
    settings = {
      style = lib.mkIf (config.modules.colorschemes.variant != null) ({
        dark = "night";
        light = "day";
      }.${config.modules.colorschemes.variant} or config.modules.colorschemes.variant);
      transparent = config.modules.colorschemes.transparent;
      styles = lib.mkIf config.modules.colorschemes.transparent {
        sidebars = "transparent";
        floats = "transparent";
      };
    };
  };
}
