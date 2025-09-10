local map = vim.keymap.set
local api = vim.api

-- 빠른 스크롤
api.nvim_set_keymap('n', 'j', '<Plug>(accelerated_jk_gj)', {})
api.nvim_set_keymap('n', 'k', '<Plug>(accelerated_jk_gk)', {})

-- 버퍼 이동
map("n", "<C-l>", ":bn<CR>", { silent = true, desc = "Next buffer" })
map("n", "<C-h>", ":bp<CR>", { silent = true, desc = "Previous buffer" })

-- Telescope
-- Telescope는 플러그인 로드 후 설정되므로 autocmd를 사용합니다.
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
map('n', '<C-x>', '<cmd>wq<CR>', { desc = "Save and Exit" })
