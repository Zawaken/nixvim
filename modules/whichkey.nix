{ config, lib, ... }:
lib.mkModule config "whichkey" {
  plugins.which-key = {
    enable = true;
    settings = {
      preset = "helix";
      delay = 500;
      keys = {
        scroll_down = "<C-Down>";
        scroll_up = "<C-Up>";
      };
    };
  };
}
