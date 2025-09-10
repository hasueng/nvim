return {
  -- 필수 라이브러리
  "nvim-lua/plenary.nvim",
  "nvim-tree/nvim-web-devicons",

  -- 테마
  {
    "f4z3r/gruvbox-material.nvim",
    lazy = false,    -- Neovim 시작 시 바로 로드
    priority = 1000, -- 다른 모든 플러그인보다 먼저 로드되도록 우선순위 설정
    config = function()
      -- 이 플러그인의 config 안에서 모든 테마 관련 설정을 처리합니다.
      -- (기존 theming.lua의 내용 전체를 여기에 넣습니다)
      require('gruvbox-material').setup({
          italics = true,
          contrast = "hard",
      })
      require("tokyonight").setup({
          style = "night",
          transparent = false,
          terminal_colors = true,
          styles = {
              comments = { italic = true },
              keywords = { italic = true },
          },
      })

      vim.opt.background = 'light'
      vim.cmd('colorscheme gruvbox-material')
      -- vim.cmd("TSEnable highlight")
      vim.cmd('highlight Normal guibg=#FCFCF2')
    end,
  },
  "sainnhe/everforest",
  "folke/tokyonight.nvim",
  "nyoom-engineering/oxocarbon.nvim",

  -- 스니펫 엔진 (vsnip)
  "hrsh7th/vim-vsnip",
  "honza/vim-snippets",

  -- 이 아래로 다른 플러그인 목록은 그대로 둡니다.
  { "akinsho/bufferline.nvim", version = "*", config = function() require("user.plugins.bufferline") end },
  { "nvim-lualine/lualine.nvim", config = function() require("user.plugins.lualine") end },
  { "RRethy/vim-illuminate", config = function() require("user.plugins.illuminate") end },
  { "simrat39/symbols-outline.nvim", config = function() require("user.plugins.symbols-outline") end },
  "rainbowhxch/accelerated-jk.nvim",
  { "nvim-telescope/telescope.nvim", tag = "0.1.8" },
  { "ibhagwan/fzf-lua", dependencies = {"nvim-lua/plenary.nvim"}, config = function() require("user.plugins.fzf-lua") end },
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate", config = function() require("user.plugins.treesitter") end },
  { "neovim/nvim-lspconfig", dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" }, config = function() require("user.plugins.lsp") end },
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-buffer", "hrsh7th/cmp-nvim-lsp", "hrsh7th/cmp-cmdline", "hrsh7th/cmp-vsnip",
      "quangnguyen30192/cmp-nvim-ultisnips", "hrsh7th/cmp-nvim-lua", "octaltree/cmp-look",
      "hrsh7th/cmp-path", "hrsh7th/cmp-calc", "f3fora/cmp-spell", "hrsh7th/cmp-emoji",
      { "tzachar/cmp-tabnine", build = "./install.sh" },
    },
    config = function() require("user.plugins.cmp") end,
  },

  -- 맨 아래에 있던 theming 플러그인 항목은 이제 완전히 삭제되었습니다.

}
