-- TODO: add function to add value under cursor to watches
-- required for rust debugging
return {
	"mfussenegger/nvim-dap",
	dependencies = {
		{ "mfussenegger/nvim-dap-python", lazy = true },
		"igorlfs/nvim-dap-view",
	},
	lazy = true,
	-- make sure this is loaded AFTER lsp-config
	priority = 100,
	keys = function()
		return {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "   Launch / Continue",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "   Step Over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "   Step Into",
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "   Step Out",
			},
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "   Toggle Breakpoint",
			},
			{
				"<leader>dc",
				function()
					require("dap-python").test_class({ config = { justMyCode = false } })
				end,
				desc = "   Test Class",
			},
			{
				"<leader>dm",
				function()
					require("dap-python").test_method({
						config = {
							justMyCode = false,
							cwd = function()
								return require("utils").find_project_root(vim.fn.expand("%:p"))
							end,
						},
					})
				end,
				desc = "   Test Method",
			},
			{
				"<leader>dl",
				function()
					require("dap").run_last()
				end,
				desc = "   Run Last Session",
			},
			{
				"<leader>dp",
				function()
					require("dap-view").jump_to_view("repl")
				end,
				desc = "   Open REPL",
			},
			{
				"<leader>dr",
				function()
					require("dap").restart()
				end,
				desc = "󱄌   Restart Session",
			},
			{
				"<leader>dx",
				function()
					require("dap").terminate()
				end,
				desc = "   Stop",
			},
			{
				"<leader>dB",
				function()
					vim.ui.input({
						prompt = "Enter condition:",
					}, function(input)
						if input ~= nil then
							require("dap").toggle_breakpoint(input)
						end
					end)
				end,
				desc = "   Conditional Breakpoint",
			},
			{
				"<leader>de",
				function()
					require("dap.ui.widgets").hover()
				end,
				desc = "   Eval under cursor",
			},
		}
	end,
	config = function()
		local dap = require("dap")
		-- allow switching of buffers on step-into action
		dap.defaults.fallback.switchbuf = "usetab,uselast"
		-- load vs-code like debug configs per project, if they exist
		-- require("dap.ext.vscode").load_launchjs(nil, { python = { "python" } })

		local dap_py = require("dap-python")
		dap_py.setup("~/.config/nvim/.virtualenvs/debugpy/bin/python", {})
		dap_py.test_runner = "pytest"

		vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "debugBreakpoint", linehl = "debugBreakpoint" })
		vim.fn.sign_define(
			"DapBreakpointCondition",
			{ text = "󰙠", texthl = "debugBreakpoint", linehl = "debugBreakpoint" }
		)
		vim.fn.sign_define(
			"DapBreakpointRejected",
			{ text = "", texthl = "debugBreakpointRej", linehl = "debugBreakpointRej" }
		)
		vim.fn.sign_define(
			"DapLogPoint",
			{ text = "", texthl = "debugLogPoint", linehl = "debugLogPoint", numhl = "debugLogPoint" }
		)
		vim.fn.sign_define(
			"DapStopped",
			{ text = "", texthl = "debugStopped", linehl = "debugStopped", numhl = "debugStopped" }
		)
		local dap_view = require("dap-view")
		dap_view.setup({
			winbar = {
				controls = {
					enabled = true,
				},
			},
		})

		dap.listeners.after.event_initialized["dapview_config"] = function()
			dap_view.open()
		end
		dap.listeners.after.event_attached["dapview_config"] = function()
			dap_view.open()
		end
		dap.listeners.before.event_terminated["dapview_config"] = function()
			dap_view.close()
		end
		dap.listeners.before.event_exited["dapview_config"] = function()
			dap_view.close()
		end
		-- python debugging
		table.insert(dap.configurations.python, 1, {
			name = "Debug Python",
			type = "python",
			request = "launch",
			program = "${file}",
			console = "integratedTerminal",
			justMyCode = false,
			cwd = function()
				return require("utils").find_project_root(vim.fn.expand("%:p"))
			end,
		})
		-- module-debugging. necessary for relative imports to work
		table.insert(dap.configurations.python, 2, {
			name = "Debug file as module",
			type = "python",
			request = "launch",
			module = function()
				-- dynamically decide if this is a module or not
				local file = vim.fn.expand("%:p")
				local src_root = require("utils").find_project_root(file)
				local rel = file:sub(#src_root + 2):gsub("/", "."):gsub("%.py$", "")
				return rel
			end,
			console = "integratedTerminal",
			justMyCode = false,
			cwd = function()
				return require("utils").find_project_root(vim.fn.expand("%:p"))
			end,
		})

		table.insert(dap.configurations.python, 3, {
			type = "python",
			request = "launch",
			name = "Launch file with arguments",
			program = "${file}",
			args = function()
				local input = vim.fn.input("Arguments: ")
				local py_cmd =
					[[python3 -c "import shlex, sys, json; print(json.dumps(shlex.split(sys.stdin.read())))"]]
				local result = vim.fn.systemlist(py_cmd, input)
				return vim.fn.json_decode(table.concat(result, "\n"))
			end,
		})

		table.insert(dap.configurations.python, {
			name = "Debug meta-graph-api-processor __main__",
			type = "python",
			request = "launch",
			module = "meta_graph_api_processor.__main__", -- wichtig: als Modul starten
			console = "integratedTerminal",
			justMyCode = false,
			cwd = vim.fn.getcwd(), -- Projekt-Root
			env = {
				PYTHONPATH = vim.fn.getcwd() .. "/packages/meta-graph-api-processor/src",
			},
		})
		table.insert(dap.configurations.python, {
			name = "Debug source-processor",
			type = "python",
			request = "launch",
			module = "source_processor.source_processor", -- wichtig: als Modul starten
			console = "integratedTerminal",
			justMyCode = false,
			cwd = vim.fn.getcwd(), -- Projekt-Root
			env = {
				PYTHONPATH = vim.fn.getcwd() .. "/packages/source-processor/src",
			},
		})
	end,
}
