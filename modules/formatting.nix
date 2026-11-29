{ config, lib, ... }:
lib.mkModule config "formatting" {
  plugins.conform-nvim = {
    enable = true;
    settings.formatters_by_ft."_" = [ "trim_whitespace" ];
  };

  keymaps = with lib.utils.keymaps; [
    (mkKeymap' "<leader>cf" (lib.nixvim.mkRaw ''
      function()
        require('conform').format({
          formatters = vim.b.conform_formatter and { vim.b.conform_formatter } or nil,
        })
      end
    '') "Format file")
  ];
}
