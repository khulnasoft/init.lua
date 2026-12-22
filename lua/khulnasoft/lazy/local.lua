local local_plugins = {
	--{
	--    "cockpit",
	--    dir = "~/personal/cockpit",
	--    config = function()
	--        require("cockpit")
	--        vim.keymap.set("n", "<leader>ct", "<cmd>CockpitTest<CR>")
	--        vim.keymap.set("n", "<leader>cr", "<cmd>CockpitRefresh<CR>")
	--    end,
	--},

	{
		"neovim-ai-agent",
		dir = "~/personal/neovim-ai-agent",
		config = function()
			local _neovim-ai-agent = require("neovim-ai-agent")
			_neovim-ai-agent.setup({
				md_files = {
					"AGENTS.md",
				},
				completion = {
					custom_rules = {
                        "~/personal/skills/skills/",
					},
					source = "cmp",
				},
			})
			vim.keymap.set("n", "<leader>9ff", function()
				_neovim-ai-agent.fill_in_function()
			end)
			vim.keymap.set("n", "<leader>9fp", function()
				_neovim-ai-agent.fill_in_function_prompt()
			end)
			vim.keymap.set("n", "<leader>9fd", function()
				_neovim-ai-agent.fill_in_function({
					additional_rules = {
                        _neovim-ai-agent:rule_from_path("~/.behaviors/debug.md"),
					},
				})
			end)
			vim.keymap.set("v", "<leader>9vv", function()
				_neovim-ai-agent.visual()
			end)
			vim.keymap.set("v", "<leader>9vp", function()
				_neovim-ai-agent.visual_prompt()
			end)
			vim.keymap.set("n", "<leader>9s", function()
				_neovim-ai-agent.stop_all_requests()
			end)
			vim.keymap.set("n", "<leader>9i", function()
				_neovim-ai-agent.info()
			end)
			vim.keymap.set("n", "<leader>9l", function()
				_neovim-ai-agent.view_logs()
			end)
			vim.keymap.set("n", "<leader>9n", function()
				_neovim-ai-agent.next_request_logs()
			end)
			vim.keymap.set("n", "<leader>9p", function()
				_neovim-ai-agent.prev_request_logs()
			end)
		end,
	},
	{
		"the-stru",
		dir = "~/personal/the-stru",
	},

	{
		"harpoon",
		dir = "~/personal/harpoon",
		config = function()
			local harpoon = require("harpoon")

			harpoon:setup()

			vim.keymap.set("n", "<leader>A", function()
				harpoon:list():prepend()
			end)
			vim.keymap.set("n", "<leader>a", function()
				harpoon:list():add()
			end)
			vim.keymap.set("n", "<C-e>", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end)

			vim.keymap.set("n", "<M-1>", function()
				harpoon:list():select(1)
			end)
			vim.keymap.set("n", "<M-2>", function()
				harpoon:list():select(2)
			end)
			vim.keymap.set("n", "<M-3>", function()
				harpoon:list():select(3)
			end)
			vim.keymap.set("n", "<M-4>", function()
				harpoon:list():select(4)
			end)
		end,
	},
}

return local_plugins
