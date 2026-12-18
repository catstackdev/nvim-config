return {
	"iwe-org/iwe.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"folke/which-key.nvim",
	},
	ft = { "markdown" },

	config = function()
		local group = vim.api.nvim_create_augroup("CybercatIweKeymaps", { clear = true })

		local pickers = {
			{ "s", "paths", "Search IWE note titles" },
			{ "f", "find_files", "Find IWE files" },
			{ "g", "grep", "Grep IWE notes" },
			{ "h", "headers", "Find headings in this note" },
			{ "b", "backlinks", "Find IWE backlinks" },
		}

		local function set_keymaps(bufnr)
			for _, p in ipairs(pickers) do
				vim.keymap.set("n", "<leader>i" .. p[1], "<cmd>IWE " .. p[2] .. "<cr>", {
					buffer = bufnr,
					desc = p[3],
					silent = true,
				})
			end
		end

		-- require("which-key").add({
		-- 	{ "<leader>fw", group = "IWE workspace" },
		-- })

		-- future attach
		vim.api.nvim_create_autocmd("LspAttach", {
			group = group,
			callback = function(event)
				local client = vim.lsp.get_client_by_id(event.data.client_id)
				if client and client.name == "iwes" then
					set_keymaps(event.buf)
				end
			end,
		})

		for _, client in ipairs(vim.lsp.get_clients({ name = "iwes" })) do
			for bufnr in pairs(client.attached_buffers) do
				set_keymaps(bufnr)
			end
		end

		require("iwe").setup({
			mappings = { enable_markdown_mappings = false },
			picker = { backend = "telescope" },
			-- picker = { backend = "snacks" },
			telescope = { setup_config = false },
		})
	end,
}
