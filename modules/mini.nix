{ config, lib, ... }:
lib.mkModule config "mini" {
  plugins.mini = {
    enable = true;
    modules = {
      pairs = { };
      comment = { };
      align = { };
      surround = { };
      trailspace = { };
      move = {
        options = {
          reindent_linewise = true;
        };
        mappings = {
          left = "<M-Left>";
          down = "<M-Down>";
          up = "<M-Up>";
          right = "<M-Right>";

          line_left = "<M-Left>";
          line_down = "<M-Down>";
          line_up = "<M-Up>";
          line_right = "<M-Right>";
        };
      };
      files = {
        mappings = {
          go_in_plus = "<Right>";
          go_out_plus = "<Left>";
          synchronize = "W";
        };
        windows = {
          preview = true;
          width_preview = 50;
        };
      };
      icons = { };
    };
    mockDevIcons = true;
  };

  autoCmd = [
    {
      event = [ "User" ];
      pattern = [ "MiniFilesBufferCreate" ];
      callback = lib.nixvim.mkRaw ''
        function(args)
          local map_buf = function(lhs, rhs)
            vim.keymap.set('n', lhs, rhs, { buffer = args.data.buf_id })
          end

          local go_in_plus = function()
            for _ = 1, vim.v.count1 do
              MiniFiles.go_in({ close_on_file = true })
            end
          end

          map_buf('<Esc>', MiniFiles.close)
          map_buf('e', go_in_plus)
          map_buf('<CR>', go_in_plus)
          map_buf('w', MiniFiles.synchronize)
        end
      '';
    }
  ];

  keymaps = with lib.utils.keymaps; [
    (mkKeymap' "<C-n>" (lib.nixvim.mkRaw ''
      function()
        local files = require('mini.files')
        if not files.close() then
          files.open(files.get_latest_path())
        end
      end
    '') "File browser")

    (mkKeymap [ "n" ] "<M-h>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_line('left')
      end
    '') "Move left")
    (mkKeymap [ "n" ] "<M-j>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_line('down')
      end
    '') "Move down")
    (mkKeymap [ "n" ] "<M-k>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_line('up')
      end
    '') "Move up")
    (mkKeymap [ "n" ] "<M-l>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_line('right')
      end
    '') "Move right")

    (mkKeymap [ "x" ] "<M-h>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_selection('left')
      end
    '') "Move left")
    (mkKeymap [ "x" ] "<M-j>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_selection('down')
      end
    '') "Move down")
    (mkKeymap [ "x" ] "<M-k>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_selection('up')
      end
    '') "Move up")
    (mkKeymap [ "x" ] "<M-l>" (lib.nixvim.mkRaw ''
      function()
        require('mini.move').move_selection('right')
      end
    '') "Move right")
  ];
}
