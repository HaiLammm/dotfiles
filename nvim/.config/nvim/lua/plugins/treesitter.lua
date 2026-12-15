return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		-- add language you want to highlight in code
		local langs = {
			"c",
			"lua",
			"vim",
			"javascript",
			"typescript",
			"tsx",
			"html",
			"go",
			"gomod",
			"gowork",
			"gosum",
			"java",
			"json",
			"zig",
		}
		require("nvim-treesitter").install(langs)

		-- highlight + indent
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				if pcall(vim.treesitter.start, args.buf) then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
