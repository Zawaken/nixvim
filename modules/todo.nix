{ config, lib, ... }:
lib.mkModule config "todo" {
  plugins.todo-comments = {
    enable = true;
    settings = {
      highlight.pattern = ".*<(KEYWORDS)\\s*:*";
      highlight.keyword = "bg";
      search.pattern = "\\s\\b(KEYWORDS)\\b\\s";
      mergeKeywords = true;
      keywords = {
        "ALERT" = {
          icon = "󱗗 ";
          color = "error";
        };
        "QUESTION" = {
          icon = " ";
          color = "info";
          alt = [
            "QUEST"
            "QSTN"
            "WTF"
            "FAQ"
          ];
        };
      };
    };
  };

  keymaps = with lib.utils.keymaps; [
    (mkKeymap' "<leader>T" "<CMD>TodoTelescope<CR>" "Show TODOs")
  ];
}
