{ config, lib, pkgs, ... }:
lib.mkModule config "telescope" {
  extraFiles = builtins.listToAttrs (map (name: {
    name = "lua/pickers/${name}";
    value.source = ./lua/pickers/${name};
  }) (builtins.attrNames (builtins.readDir ./lua/pickers)));

  plugins = {
    sqlite-lua.enable = true;

    telescope = {
      enable = true;
      lazyLoad.enable = false;

      settings.defaults = {
        no_ignore = true;
        no_ignore_parent = true;
        hidden = true;
        use_regex = true;
        file_ignore_patterns = [
          "^\\.git/"
          "^\\.stack-work/"
          "^node_modules/"
          "^\\.DS_Store"
        ];
        mappings.i = {
          "<esc>" = lib.nixvim.mkRaw "require('telescope.actions').close";
          "<C-h>" = "which_key";
        };
        sorting_strategy = "ascending";
        results_title = false;
        layout_strategy = "horizontal";
      };
      extensions = {
        frecency = {
          enable = true;
          settings = {
            db_safe_mode = false;
            matcher = "fuzzy";
          };
        };
        ui-select.enable = true;
        fzy-native = {
          enable = true;
          settings = {
            override_file_sorter = true;
            override_generic_sorter = true;
          };
        };
        undo.enable = true;
        media-files.enable = true;
        advanced-git-search.enable = true;
        zoxide.enable = true;
      };
    };

    lz-n.plugins = [
      {
        __unkeyed-1 = "smart-open.nvim";
        keys = [ "<leader>f" "<leader>F" ];
        before = lib.nixvim.mkRaw ''
          function()
            require('lz.n').trigger_load('telescope.nvim')
          end
        '';
        after = lib.nixvim.mkRaw ''
          function()
            require("telescope").load_extension("smart_open")
          end
        '';
      }
      {
        __unkeyed-1 = "vimplugin-search.nvim";
        keys = [ "<leader>f" "<leader>F" ];
        after = lib.nixvim.mkRaw ''
          function()
            local tab_bar = require('search.tab_bar')
            local tab_bar_create = tab_bar.create
            tab_bar.create = function(conf)
              conf.border = "none"
              return tab_bar_create(conf)
            end

            local search_opts = {
              layout_strategy = nil,
              layout_config = { height = 0.7 },
            }
            require('search').setup({
              initial_tab = 1,
              tabs = {
                {
                  name = "Files",
                  tele_func = function(opts)
                    opts = vim.tbl_deep_extend("force",
                      opts or {},
                      search_opts
                    )
                    require("telescope").extensions.smart_open.smart_open(opts)
                  end,
                },
                {
                  name = "Grep",
                  tele_func = function(opts)
                    opts = vim.tbl_deep_extend("force",
                      opts or {},
                      search_opts,
                      {
                        entry_maker = require('pickers').prettyGrepEntryMaker(opts),
                      }
                    )
                    require("telescope.builtin").live_grep(opts)
                  end,
                },
                {
                  name = "Directories",
                  tele_func = function(opts)
                    opts = vim.tbl_deep_extend("force",
                      opts or {},
                      search_opts
                    )
                    require('telescope').extensions.zoxide.list(opts)
                  end,
                },
                {
                  name = "TODOs",
                  tele_func = function(opts)
                    opts = vim.tbl_deep_extend("force",
                      opts or {},
                      search_opts
                    )
                    require("telescope").extensions["todo-comments"].todo(opts)
                  end,
                },
              }
            })
          end
        '';
      }
    ];
  };

  extraPlugins = with pkgs.vimPlugins; [
    {
      plugin = search;
      optional = true;
    }
    {
      plugin = smart-open-nvim;
      optional = true;
    }
  ];

  keymaps = with lib.utils.keymaps; [
    (mkKeymap' "<leader>f" (lib.nixvim.mkRaw ''
      function()
        require('search').open({ tab_name = 'Files' })
      end
    '') "Find Files")
    (mkKeymap' "<leader>F" (lib.nixvim.mkRaw ''
      function()
        require('search').open({ tab_name = 'Grep' })
      end
    '') "Live Grep")
    (mkKeymap' "<leader>b" (lib.nixvim.mkRaw ''
      function()
        require('lz.n').trigger_load('telescope.nvim')
        local ok, builtin = pcall(require, 'telescope.builtin')

        if ok then
          builtin.buffers()
        else
          vim.cmd.ls()
        end
      end
    '') "Bufferlist")
  ];

  extraPackages = with pkgs; [ ripgrep ];
}
