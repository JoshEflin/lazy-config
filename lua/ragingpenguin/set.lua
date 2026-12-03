vim.opt.guicursor = ""

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = true

vim.opt.swapfile = false
vim.opt.backup = false

-- Get home directory, handling Windows env vars properly
local home = os.getenv("HOME")
if not home then
    home = os.getenv("USERPROFILE")
end
if not home then
    local drive = os.getenv("HOMEDRIVE")
    local path = os.getenv("HOMEPATH")
    if drive and path then
        home = drive .. path
    end
end

if home then
    vim.opt.undodir = home:gsub("\\", "/") .. "/.vim/undodir"
else
    vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
end
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 12
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
vim.opt.colorcolumn = '80'
vim.opt.runtimepath:prepend("/home/ragingpenguin/.opam/default/share/ocp-indent/vim")
