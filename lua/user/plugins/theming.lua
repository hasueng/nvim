-- 이 파일은 테마 설정을 관리하고, 가장 마지막에 실행됩니다.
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
vim.cmd("TSEnable highlight")
vim.cmd('highlight Normal guibg=#FCFCF2')
