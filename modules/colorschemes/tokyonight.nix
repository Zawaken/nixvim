{ config, lib, ... }:
lib.utils.mkColorschemeModule config "tokyonight" {
  colorschemes.tokyonight = {
    enable = true;
    settings = {
      transparent = config.modules.colorschemes.transparent;
      styles = lib.mkIf config.modules.colorschemes.transparent {
        sidebars = "transparent";
        floats = "transparent";
      };
    };
  };
}
