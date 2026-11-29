{
  config = {
    clipboard = {
      register = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    opts = {
      backup = false;
      swapfile = false;
      undofile = true;
      mouse = "";
      smartcase = true;
      updatetime = 1000;
      timeoutlen = 350;
      cursorline = false;
      signcolumn = "yes";
      wrap = false;
      foldmethod = "expr";
      foldexpr = "v:lua.vim.treesitter.foldexpr()";
      foldlevelstart = 1;
      viewoptions = "folds";

      number = true;
      relativenumber = true;
      list = true;
      listchars = {
        tab = ":┊»";
        eol = "¬";
      };
      splitbelow = true;
      splitright = true;
      ignorecase = true;
      filetype = "on";
      hlsearch = true;

      tabstop = 2;
      shiftwidth = 2;
      smartindent = true;
      smarttab = true;
      autoindent = true;
      expandtab = true;
    };
  };
}
