{ config, lib, ... }: {
  globals = {
    mapleader = ",";
    maplocalleader = ",";
  };
  keymaps = with lib.utils.keymaps; [
    (mkKeymap' "<leader>c" "<CMD>nohlsearch<CR>" "Clear Search Selection")
    (mkKeymap' "<leader>n" (lib.nixvim.mkRaw ''
      function()
        require('utils.smth')
        CopyMode()
      end
    '') "Enter CopyMode")
    (mkKeymap' "<leader>s" ":%!sort<CR>" "Sort lines")
  ];
}
