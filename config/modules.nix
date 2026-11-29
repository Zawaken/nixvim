{ lib, pkgs, config, ... }:
# let
#   plugins = [
#
#   ];
# in
{
  options = {
    luaModules = lib.mkOption {
      type = with lib.types; listOf (either path (attrsOf str));
      default = [ ];
      description = "List of lua files/directories or attribute sets with inline lua code, each added to the lua/ directory under its own name";
    };
  };
  config = {
    extraFiles = let
      attrUtils = builtins.filter builtins.isAttrs config.luaModules;
      pathUtils = builtins.filter builtins.isPath config.luaModules;

      isDir = util:
        (builtins.readDir (dirOf util))."${baseNameOf (toString util)}" or null == "directory";

      attrFiles = builtins.concatLists (
        map (
          util:
            map (name: {
              name = "lua/${name}.lua";
              value.text = builtins.getAttr name util;
            }) (builtins.attrNames util)
        ) attrUtils
      );

      pathFiles = builtins.concatMap (
        util:
          if isDir util
          then
            map (luaFile: {
              name = "lua/${lib.removePrefix "${toString util}/" (toString luaFile)}";
              value.source = luaFile;
            }) (lib.filesystem.concatPaths {
              paths = [ util ];
              suffix = ".lua";
              filterDefault = false;
            })
          else [
            {
              name = "lua/${baseNameOf (toString util)}";
              value.source = util;
            }
          ]
      ) pathUtils;

      sharedUtilFiles = map (util: {
        name = "lua/utils/${baseNameOf (toString util)}";
        value.source = util;
      }) (lib.filesystem.concatPaths {
        paths = [ ../utils ];
        suffix = ".lua";
        filterDefault = false;
      });
    in
      builtins.listToAttrs (attrFiles ++ pathFiles ++ sharedUtilFiles);
    modules = lib.enable [
      "buffers"
      "completions"
      "folds"
      "dap"
      "formatting"
      "git"
      "linting"
      "lsp"
      "lualine"
      "mini"
      "neorg"
      "ui"
      "obsidian"
      "qmk"
      "snacks"
      "telescope"
      "terminal"
      "todo"
      "treesitter"
      "trouble"
      "whichkey"
      "zen"
    ]
      // {
        colorschemes = {
          selected = "tokyonight";
          transparent = true;
        };
        languages = {
          all.enable = true;
        };
      };
    plugins = lib.enable [
      "nix"
      "neocord"
      "intellitab"
    ];

    # plugins = builtins.listToAttrs (map (name: {
    #   name = name;
    #   value = { enable = true; };
    # }) plugins);

    extraPlugins = with pkgs.vimPlugins; [
      vim-sleuth

      yuck-vim
    ];
  };
}
