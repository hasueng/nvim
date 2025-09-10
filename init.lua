-- 1. Neovim 기본 옵션과 키맵을 플러그인 로드 전에 먼저 설정합니다.
-- require("user.options")
-- require("user.keymaps")
-- -----------------------------------------------------------------------------
-- 1. Neovim 기본 옵션 설정
-- -----------------------------------------------------------------------------
vim.g.mapleader = " " -- 리더 키 설정
vim.g.python3_host_prog = os.getenv("HOME") .. "/.venvs/nvim/bin/python"

local opt = vim.opt

-- 줄 번호
opt.number = true
opt.relativenumber = true

-- 탭 및 들여쓰기
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- 검색
opt.ignorecase = true
opt.smartcase = true

-- UI 및 동작
opt.mouse = 'a'
opt.clipboard = 'unnamedplus'
opt.termguicolors = true
opt.cursorline = true
opt.cursorcolumn = true

-- 코드 접기
opt.foldmethod = "indent"
opt.foldenable = true
opt.foldlevel = 99

-- -----------------------------------------------------------------------------
-- 2. 키맵 설정
-- -----------------------------------------------------------------------------
local map = vim.keymap.set
local api = vim.api

-- 빠른 스크롤
api.nvim_set_keymap('n', 'j', '<Plug>(accelerated_jk_gj)', {})
api.nvim_set_keymap('n', 'k', '<Plug>(accelerated_jk_gk)', {})

-- 버퍼 이동
map("n", "<C-l>", ":bn<CR>", { silent = true, desc = "Next buffer" })
map("n", "<C-h>", ":bp<CR>", { silent = true, desc = "Previous buffer" })

-- Telescope (플러그인 로드 후 설정되도록 autocmd 사용)
vim.api.nvim_create_autocmd("User", {
  pattern = "TelescopeReady",
  callback = function()
    local builtin = require("telescope.builtin")
    map('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
    map('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
    map('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
    map('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
  end
})

-- FZF (fzf-lua)
map("n", ";", ":Files<CR>", { silent = true, desc = "FZF Find files" })
map('n', '[', function()
  local word = vim.fn.expand("<cword>")
  vim.cmd("Rg " .. word)
end, { desc = "FZF Search word under cursor" })

-- Symbols Outline
map('n', '<C-m>', '<cmd>SymbolsOutline<CR>', { desc = "Toggle Symbols Outline" })

-- 저장 및 종료
map('n', '<C-x>', '<cmd>bd<CR>', { desc = "Save and Exit" })


-- 3. lazy.nvim 부트스트랩 및 실행
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 'user' 폴더의 init.lua (플러그인 목록)를 lazy.nvim에 전달합니다.
require("lazy").setup("user")
