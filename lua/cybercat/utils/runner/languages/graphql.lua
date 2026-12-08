return {
	filetypes = { "graphql" },

	resolve = function(ctx)
		-- Check api CLI
		if vim.fn.executable("api") == 0 then
			vim.notify("api CLI is not installed or not in PATH", vim.log.levels.ERROR)
			return
		end

		-- Find .api.toml in the current project or its ancestors
		local config = vim.fs.find(".api.toml", {
			path = ctx.dir,
			upward = true,
		})[1]

		if not config then
			vim.notify("No .api.toml found.\n" .. "Run this file inside an api CLI project.", vim.log.levels.ERROR)
			return
		end

		local root = vim.fs.dirname(config)

		return {
			"api",
			"gql",
			"-e",
			"query",
			"@" .. ctx.file,
			"-v",
		}, root
	end,
}
