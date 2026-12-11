return 
{
	{
		"ibhagwan/fzf-lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			keymap = {
				builtin = {
					["preview-up"] = "<PageUp>",
					["preview-down"] = "<PageDown>",
				},
				fzf = {
					["tab"] = "down",
					["shift-tab"] = "up",
				},
			},

			files = {
				fd_opts = "--color=never --type f --type d --type l --hidden --follow --exclude .git",
				actions = {

					["default"] = function(selected, opts)
						local fzf = require("fzf-lua")
						local actions = require("fzf-lua.actions")
						local cwd = opts.cwd or vim.fn.getcwd()
						local path = selected[1]
						if not vim.startswith(path, "/") then
							path = cwd .. "/" .. path
						end
						if vim.fn.isdirectory(path) == 1 then
							fzf.files({ cwd = path })
						else
							actions.file_edit(selected, opts)
						end
					end,

					["ctrl-l"] = function(selected, opts)
						local fzf = require("fzf-lua")
						local cwd = opts.cwd or vim.fn.getcwd()
						local path = selected[1]
						if not vim.startswith(path, "/") then
							path = cwd .. "/" .. path
						end
						if vim.fn.isdirectory(path) == 1 then
							fzf.files({ cwd = path })
						else
							fzf.files({ cwd = vim.fn.fnamemodify(path, ":h") })
						end
					end,

					["ctrl-h"] = function(_, opts)
						local cwd = opts.cwd or vim.fn.getcwd()
						require("fzf-lua").files({ cwd = vim.fn.fnamemodify(cwd, ":h") })
					end,
				},
			}
		}
	}
}
