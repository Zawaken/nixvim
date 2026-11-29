{ inputs, config, lib, pkgs, ... }:
lib.utils.mkLanguageModule config "nix" {
  plugins = {
    hmts.enable = false;

    lsp.servers = {
      statix.enable = true;
      nixd = {
        enable = true;
        settings = let
          flakeExpr =
            # nix
            ''(builtins.getFlake "${inputs.self}")'';
          systemExpr =
            # nix
            ''''${builtins.currentSystem}'';
        in {
          formatting.command = ["nix fmt"];

          nixpkgs.expr =
            # nix
            "import ${flakeExpr}.inputs.nixpkgs { system = ${systemExpr}; }";

          options = {
            # NOTE: These slow down everything significantly

            # nixvim.expr =
            #   # nix
            #   "${flakeExpr}.packages.${systemExpr}.nvim.options";
            #
            # nixos.expr =
            #   # nix
            #   "${flakeExpr}.inputs.dotfiles.nixosConfigurations.runix.options";
            #
            # home-manager.expr =
            #   # nix
            #   "${flakeExpr}.inputs.dotfiles.homeConfigurations.runar.options";
          };
        };
      };
    };

    lint = {
      lintersByFt.nix = ["deadnix"];

      linters.deadnix.cmd = lib.getExe pkgs.deadnix;
    };

    conform-nvim.settings = {
      formatters_by_ft.nix = ["nixfmt"];

      formatters = {
        nixfmt.command = lib.getExe pkgs.nixfmt;

        alejandra = {
          command = lib.getExe pkgs.alejandra;
          args = ["--quiet" "-"];
        };
      };
    };
  };

  files."ftplugin/nix.lua".keymaps = with lib.utils.keymaps; [
    (mkBufferKeymap' "<leader>tf" (lib.nixvim.mkRaw ''
      function()
        require('lz.n').trigger_load('telescope.nvim')
        require('pickers').formatterPicker({ "nixfmt", "alejandra" })
      end
    '') "Pick formatter")
  ];
}
