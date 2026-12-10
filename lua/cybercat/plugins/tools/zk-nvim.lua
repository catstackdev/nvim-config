return {
	"zk-org/zk-nvim",

	ft = "markdown",

	cmd = {
		"ZkNew",
		"ZkNotes",
		"ZkTags",
		"ZkBacklinks",
		"ZkLinks",
		"ZkInsertLink",
		"ZkNewFromTitleSelection",
	},

	keys = {
		{
			"<leader>zn",
			function()
				require("zk.commands").get("ZkNew")({
					dir = "inbox",
					title = vim.fn.input("Title: "),
				})
			end,
			desc = "zk: new inbox note",
		},

		{
			"<leader>fn",
			function()
				require("zk.commands").get("ZkNew")({
					dir = "inbox",
					title = vim.fn.input("Title: "),
				})
			end,
			desc = "zk: new inbox note",
		},

		{
			"<leader>zf",
			"<cmd>ZkNotes { sort = { 'modified' } }<cr>",
			desc = "zk: find notes",
		},

		{
			"<leader>zg",
			function()
				require("zk.commands").get("ZkNotes")({
					sort = { "modified" },
					match = { vim.fn.input("Search: ") },
				})
			end,
			desc = "zk: full-text search",
		},

		{
			"<leader>zt",
			"<cmd>ZkTags<cr>",
			desc = "zk: tags",
		},

		{
			"<leader>zb",
			"<cmd>ZkBacklinks<cr>",
			desc = "zk: backlinks",
		},

		{
			"<leader>zl",
			"<cmd>ZkLinks<cr>",
			desc = "zk: outgoing links",
		},

		{
			"<leader>zi",
			"<cmd>ZkInsertLink<cr>",
			desc = "zk: insert link",
		},

		{
			"<leader>zn",
			":'<,'>ZkNewFromTitleSelection { dir = 'inbox' }<cr>",
			mode = "v",
			desc = "zk: new from selection",
		},
	},

	config = function()
		require("zk").setup({
			-- "telescope" | "fzf_lua" | "snacks_picker" | "minipick" | "select"
			picker = "telescope",

			lsp = {
				config = {
					name = "zk",
					cmd = { "zk", "lsp" },
					filetypes = { "markdown" },
				},
				auto_attach = {
					enabled = true,
				},
			},
		})
	end,
}
