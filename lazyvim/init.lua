-- From LazyVim's starter (github.com/LazyVim/starter)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Prettier's defaults would restyle every JS/TS file, Prettier project or not
vim.g.lazyvim_prettier_needs_config = true

require("lazy").setup({
	install = { colorscheme = { "catppuccin", "habamax" } },
	performance = {
		rtp = {
			disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
		},
	},
	spec = {
		{ "folke/tokyonight.nvim", enabled = false },
		{ "LazyVim/LazyVim", import = "lazyvim.plugins", opts = { colorscheme = "catppuccin-mocha" } },
		{ import = "lazyvim.plugins.extras.ai.sidekick" },
		{ import = "lazyvim.plugins.extras.formatting.prettier" },
		{ import = "lazyvim.plugins.extras.lang.typescript" },
		{ import = "lazyvim.plugins.extras.linting.eslint" },

		{
			"stevearc/conform.nvim",
			opts = function(_, opts)
				local conform = require("conform")

				-- Most hk projects define no format hook; asked once per root, as each ask spawns hk
				local has_format_hook = setmetatable({}, {
					__index = function(t, root)
						-- vim.system throws when hk is not on PATH
						t[root] = vim.fn.executable("hk") == 1
							and vim.system({ "hk", "run", "format", "--plan" }, { cwd = root }):wait().code == 0
						return t[root]
					end,
				})
				-- A function, as vim.fs.root returns the marker's parent: ".config" for ".config/hk.pkl"
				local function is_hk_root(name, dir)
					return name == "hk.pkl" or name == ".config" and vim.uv.fs_stat(dir .. "/.config/hk.pkl") ~= nil
				end
				local function hk_root(bufnr)
					local root = vim.fs.root(bufnr, is_hk_root)
					return root and has_format_hook[root] and root or nil
				end

				-- A project that states no style gets this repo's hk; the LSP goes first, for what hk doesn't cover
				local function by_project(formatters)
					return function(bufnr)
						if hk_root(bufnr) then
							return { "hk", lsp_format = "first" }
						end
						local names = formatters
						if type(names) == "function" then
							names = names(bufnr) or {}
						end
						local has_style = vim.fs.root(bufnr, ".editorconfig")
							or vim.iter(ipairs(names)):any(function(_, name)
								-- Installed isn't chosen: Mason puts stylua and shfmt everywhere
								local info = conform.get_formatter_info(name, bufnr)
								return info.available and info.cwd ~= nil
							end)
						return has_style and names or { "hk_dotfiles", lsp_format = "first" }
					end
				end
				for ft, formatters in pairs(opts.formatters_by_ft) do
					opts.formatters_by_ft[ft] = by_project(formatters)
				end
				-- "_": filetypes with no formatters_by_ft entry
				opts.formatters_by_ft["_"] = by_project({})

				local hk = {
					command = "hk",
					args = { "run", "format", "--no-stage", "$FILENAME" },
					-- hk fixes files in place, so conform hands it a temp copy of the buffer
					stdin = false,
					require_cwd = true,
					-- 1 keeps hk's fixes when a lint error remains; the commit reports it
					exit_codes = { 0, 1 },
				}
				opts.formatters.hk = vim.tbl_extend("force", hk, {
					cwd = function(_, ctx)
						return hk_root(ctx.buf)
					end,
				})
				-- Runs where .config/mise.toml supplies the tools; nil if ~/.config/lazyvim isn't a link here
				local dotfiles = vim.fs.root(vim.fn.resolve(vim.fn.stdpath("config")), is_hk_root)
				opts.formatters.hk_dotfiles = vim.tbl_extend("force", hk, {
					cwd = function()
						return dotfiles
					end,
				})
			end,
		},
	},
})
