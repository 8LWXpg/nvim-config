local function gh(args, cwd)
	local ok, obj = pcall(function() return vim.system(vim.list_extend({ 'gh' }, args), { cwd = cwd, text = true }):wait(5000) end)
	if ok and obj.code == 0 then return vim.trim(obj.stdout) end
end

---@type vim.lsp.Config
return {
	before_init = function(params, config)
		local root = vim.fs.root(config.root_dir, '.git')
		local info = gh({ 'api', 'repos/{owner}/{repo}', '--jq', '[.id, .owner.login, .name, .owner.type] | @tsv' }, config.root_dir)
		local repos
		if root and info then
			local id, owner, name, kind = unpack(vim.split(info, '\t'))
			repos = {
				{
					id = tonumber(id),
					owner = owner,
					name = name,
					organizationOwned = kind == 'Organization',
					workspaceUri = vim.uri_from_fname(root),
				},
			}
		end
		params.initializationOptions = {
			sessionToken = gh({ 'auth', 'token' }),
			repos = repos,
			experimentalFeatures = { all = true },
		}
	end,
}
