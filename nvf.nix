{ config, pkgs, ... }:
{
  programs.nvf = {
    enable = true;
    settings = {
      vim = {
        lineNumberMode = "relNumber";

        # Theme
        theme = {
          enable = true;
          name = "tokyonight";
          style = "storm";
        };

        # Languages + LSP
        lsp.enable = true;
        languages = {
          enableTreesitter = true;
          enableFormat = true;

          nix.enable = true;
          python.enable = true;
          html.enable = true;
          css.enable = true;
          ts = {
            enable = true;  # handles JS/TS
          };
        };

        # Autocompletion (replaces cmp manually)
        autocomplete = {
          nvim-cmp.enable = true;
        };

        autopairs = {
          nvim-autopairs.enable = true;
        }; 

        # Telescope (fuzzy finder)
        telescope.enable = true;

        # File tree
        filetree = {
          nvimTree = {
            enable = true;
          };
        };

        # Statusline
        statusline = {
          lualine = {
            enable = true;
          };
        };

        # Which key
        binds = {
          whichKey.enable = true;
        };

        # Git
        git = {
          enable = true;
          gitsigns.enable = true;
        };

        # Quality of life
        
	visuals = {
          indent-blankline.enable = true;
        };
        
	treesitter = {
          enable = true;
          autotagHtml = true;
        };

        # Comments
        comments = {
          comment-nvim.enable = true;
        };
      };
    };
  };
}
