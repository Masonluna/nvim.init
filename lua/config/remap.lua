vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>vs", ":vsp<CR>")
vim.keymap.set("n", "<leader>hs", ":sp<CR>")
vim.keymap.set("n", "<leader>wh", "<C-w>h")
vim.keymap.set("n", "<leader>wl", "<C-w>l")
vim.keymap.set("n", "<leader>wj", "<C-w>j")
vim.keymap.set("n", "<leader>wk", "<C-w>k")

vim.keymap.set("x", "<leader>p", "\"_dP")

vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")

vim.keymap.set("n", "<leader>d", "\"_d")
vim.keymap.set("v", "<leader>d", "\"_d")

vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "<leader>f", function()
		vim.lsp.buf.format()
end)

vim.keymap.set("n", "]q", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "[q", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left>")
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

vim.keymap.set("n", "<C-/>", "<cmd>nohlsearch<CR>")

-- Terminal Mode
vim.keymap.set("n", "<leader>t", ":terminal<CR>")
vim.keymap.set("v", "<leader>t", ":terminal<CR>")
vim.keymap.set("t", "<C-t><C-c>", "<C-\\><C-N>")


-- LSP
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Diagnostic list' })
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, { desc = 'LSP rename' })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = 'LSP code action' })
vim.keymap.set('n', '<leader>cf', function()
    vim.lsp.buf.code_action({
        context = { only = { 'quickfix' } },
        apply = true,
    })
end, { desc = 'LSP apply quickfix' })

-- Telescope
vim.keymap.set('n', '<leader>pf', function() require('telescope.builtin').find_files() end)
vim.keymap.set('n', '<C-p>', function() require('telescope.builtin').git_files() end)
vim.keymap.set('n', '<leader>ps', function()
    require('telescope.builtin').grep_string({
        shorten_path = true,
        search = vim.fn.input("Grep > "),
    })
end)

-- Harpoon
local function harpoon() return require("harpoon") end
vim.keymap.set("n", "<leader>a", function() harpoon():list():add() end)
vim.keymap.set("n", "<C-e>", function() harpoon().ui:toggle_quick_menu(harpoon():list()) end)
vim.keymap.set("n", "<C-h>", function() harpoon():list():select(1) end, { noremap = true })
vim.keymap.set("n", "<C-j>", function() harpoon():list():select(2) end)
vim.keymap.set("n", "<C-k>", function() harpoon():list():select(3) end)
vim.keymap.set("n", "<C-l>", function() harpoon():list():select(4) end)
vim.keymap.set("n", "<C-S-P>", function() harpoon():list():prev() end)
vim.keymap.set("n", "<C-S-N>", function() harpoon():list():next() end)
vim.keymap.set("n", "<leader>hc", function() harpoon():list():clear() end)



-- Undo Tree
vim.keymap.set("n", "<leader>u", "<cmd>Telescope undo<CR>", {
    desc = "Undo history (Telescope)",
})


-- Visual Studio (Only works if devenv works)
vim.keymap.set("n", "<leader>o", function()
	local path = vim.b.netrw_curdir .. "\\" .. vim.fn.getline("."):gsub("/$", "")
	vim.system({ "devenv", path }, { detach = true })
end, { silent = true })


-- Git
vim.keymap.set('n', '<leader>gf', ':Git fetch<CR>')
vim.keymap.set('n', '<leader>gg', ':Git pull<CR>')
vim.keymap.set('n', '<leader>gp', ':Git push<CR>')
vim.keymap.set('n', '<leader>gs', ':Git status<CR>')
vim.keymap.set('n', '<leader>gc', ":Git commit<CR>")
vim.keymap.set('n', '<leader>gp', ":Git push<CR>")
vim.keymap.set('n', '<leader>go', ':Git<CR>')
vim.keymap.set('n', '<leader>gb<Space>', ':Git branch ')
vim.keymap.set('n', '<leader>gc<Space>', ':Git checkout ')

-- Git (DIFFVIEW)
vim.keymap.set('n', '<leader>do', function()
    vim.ui.input({ prompt = "Diff against branch: ", default = "master" }, function(base)
        if base and base ~= "" then
            vim.cmd("DiffviewOpen " .. base .. "...HEAD")
        end
    end)
end, { desc = "Diffview: changes since fork point" })
vim.keymap.set('n', '<leader>dc', ':DiffviewClose<CR>', { desc = "Diffview: close" })

-- Git (FLOG)
-- I can't think of any time where I'd rather use :Flog instead of :Flogsplit
vim.keymap.set('n', '<leader>F', ':Flogsplit<CR>')

-- Hot Reload keymap
vim.keymap.set('n', '<leader>rk', function()
    package.loaded["config.remap"] = nil
    require("config.remap")
    vim.notify("Keymaps reloaded")
end, { desc = "Reload keymaps" })
