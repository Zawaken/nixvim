{ lib, ... }: {
  options = {
    modules.colorschemes = {
      selected = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "tokyonight";
        description = "The colorscheme to use.";
      };

      variant = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "mirage";
        description = "Variant of the selected colorscheme.";
      };

      transparent = lib.mkEnableOption "transparent colorscheme background";
    };
  };
}
