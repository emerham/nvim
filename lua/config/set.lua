-- fat curosr
vim.opt.guicursor = ""
-- No more mouse mode
vim.opt.mouse = ""
-- Numbers, yes
vim.opt.number = true
-- Relative numbers, even more yes
vim.opt.relativenumber = true
-- Encoding
vim.opt.encoding = "utf-8"
-- We want 4 indents
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.list = true
vim.opt.exrc = true
vim.opt.secure = true
vim.opt.showbreak = '⮡'
vim.opt.listchars = {
    leadmultispace='····|···¦···┆···┊',
    tab='→—',
    eol='¬'
}
vim.opt.wildmenu = true
vim.opt.wildmode = 'longest,full'
-- Update Auto Completion option
vim.opt.completeopt = { "menuone", "noselect", "popup" }
-- Wrap lines?
vim.opt.wrap = false
-- Don't keep showing the search after search
vim.opt.hlsearch = false
-- Show match while searching
vim.opt.incsearch = true
-- Good colors
vim.opt.termguicolors = true
-- Give me that column
vim.opt.colorcolumn = '80'
-- Don't scroll all to the top when scrolling
vim.opt.scrolloff = 8
-- Always keep that sign column gutter
vim.opt.signcolumn = "yes"
-- Fast updates
vim.opt.updatetime = 50
-- No more swap files, instead keep a permanent history
vim.opt.swapfile = false
vim.opt.backup = false
-- HOME for Linux and USERPROFILE for Windows
vim.opt.undodir = (os.getenv("HOME") or os.getenv("USERPROFILE")) .. "/.vim/undodir"
vim.opt.undofile = true
-- NetRW settings
vim.g.netrw_banner = 0
-- Window Borders
vim.opt.winborder = 'single'
-- Folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
