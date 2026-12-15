return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		-- REQUIRED
		require("harpoon"):setup({})
		-- REQUIRED
		-- Keymaps live in lua/config/remap.lua
	end,
}
