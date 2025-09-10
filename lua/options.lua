local opt = vim.opt

-- 줄 번호
opt.number = true
opt.relativenumber = true

-- 탭 관련
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- 검색
opt.ignorecase = true
opt.smartcase = true

-- 기타
opt.mouse = 'a'
opt.clipboard = 'unnamedplus'
opt.termguicolors = true
opt.cursorline = true
opt.cursorcolumn = true

-- 코드 접기
opt.foldmethod = "indent"
opt.foldenable = true
opt.foldlevel = 99
