--
vim.opt.shadafile = "NONE"

--line number
vim.opt.number = true
vim.opt.relativenumber = true

--copypaste!
if vim.env.SSH_TTY then
    vim.g.clipboard = {
        name = "OSC 52",
        copy = {
            ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
            ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
        },
        paste = {
            ["+"] = require("vim.ui.clipboard.osc52").paste("+"),
            ["*"] = require("vim.ui.clipboard.osc52").paste("*"),
        },
    }
end

--tab
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4

--case
vim.opt.ignorecase = true
vim.opt.smartcase = true

--misc
vim.opt.wrap = false
vim.opt.swapfile = false
--vim.opt.scroll = 10
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.fillchars = "eob: "

--color
vim.opt.termguicolors = true

--wildmenu
vim.opt.wildignore = {
    --directory
    "*/obj/*",
    "*/bin/*",
    "*/debug/*",

    --files
    "*.exe",
    "*.obj",
    "*.ilk",
    "*.pdb",
}
