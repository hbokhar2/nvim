vim.g.mapleader = " "

local M = {}

function M.setupFzfKeybinds()
	vim.keymap.set("n", "<leader>f", function()
		require("fzf-lua").files()
	end, { desc = "Search files within PWD" })

	vim.keymap.set("n", "<leader>g", function()
		require("fzf-lua").live_grep()
	end, { desc = "Grep search" })

	vim.keymap.set("n", "<leader>h", function()
		require("fzf-lua").help_tags()
	end, { desc = "Search help tags" })
end

M.setupFzfKeybinds()
