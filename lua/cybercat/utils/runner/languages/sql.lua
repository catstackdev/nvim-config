-- return {
-- 	filetypes = { "sql" },
--
-- 	resolve = function(ctx)
-- 		return {
-- 			"psql",
-- 			"-X",
-- 			"-v",
-- 			"ON_ERROR_STOP=1",
-- 			"-f",
-- 			ctx.file,
-- 		}, ctx.dir
-- 	end,
-- }

-- Project environment (.envrc)
-- Create .envrc in project root:
--
-- export PGHOST=localhost
-- export PGPORT=5433
-- export PGUSER=learner
-- export PGDATABASE=shop
--
-- Enable once:
-- direnv allow

-- PostgreSQL password (~/.pgpass)
-- Create ~/.pgpass:
--
-- localhost:5433:shop:learner:YOUR_PASSWORD
--
-- Restrict permissions:
-- chmod 600 ~/.pgpass

return {
	filetypes = { "sql" },

	resolve = function(ctx)
		-- Check direnv environment
		local required = {
			"PGHOST",
			"PGPORT",
			"PGUSER",
			"PGDATABASE",
		}

		local missing = {}

		for _, name in ipairs(required) do
			if not vim.env[name] or vim.env[name] == "" then
				table.insert(missing, name)
			end
		end

		if #missing > 0 then
			vim.notify(
				"PostgreSQL environment missing: "
					.. table.concat(missing, ", ")
					.. "\nSetup .envrc and run: direnv allow",
				vim.log.levels.ERROR
			)
			return
		end

		-- Check ~/.pgpass
		local pgpass = vim.fn.expand("~/.pgpass")

		if vim.fn.filereadable(pgpass) == 0 then
			vim.notify(
				"PostgreSQL password file not found: "
					.. pgpass
					.. "\nAdd your password to ~/.pgpass"
					.. "\nThen run: chmod 600 ~/.pgpass",
				vim.log.levels.ERROR
			)
			return
		end

		return {
			"psql",
			"-X",
			"-v",
			"ON_ERROR_STOP=1",
			"-f",
			ctx.file,
		}, ctx.dir
	end,
}
