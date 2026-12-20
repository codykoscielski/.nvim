-- Debugging: Delve for Go, Xdebug for PHP (incl. Sail/Docker path mappings).
return {
	"mfussenegger/nvim-dap",
	dependencies = {
		{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" }, opts = {} },
		{ "theHamsta/nvim-dap-virtual-text", opts = {} },
		{ "leoluz/nvim-dap-go", opts = {} },
	},
	config = function()
		local dap, dapui = require("dap"), require("dapui")

		dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
		dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
		dap.listeners.before.event_exited["dapui"] = function() dapui.close() end

		vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
		vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticWarn", linehl = "Visual" })

		-- PHP / Xdebug (set xdebug.client_port=9003, xdebug.start_with_request=yes)
		dap.adapters.php = {
			type = "executable",
			command = vim.fn.stdpath("data") .. "/mason/bin/php-debug-adapter",
		}
		dap.configurations.php = {
			{
				type = "php",
				request = "launch",
				name = "Listen for Xdebug (local)",
				port = 9003,
			},
			{
				type = "php",
				request = "launch",
				name = "Listen for Xdebug (Sail / Docker)",
				port = 9003,
				pathMappings = { ["/var/www/html"] = "${workspaceFolder}" },
			},
		}
	end,
	keys = {
		{ "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
		{ "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "Conditional breakpoint" },
		{ "<leader>dc", function() require("dap").continue() end, desc = "Continue / start" },
		{ "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to cursor" },
		{ "<leader>di", function() require("dap").step_into() end, desc = "Step into" },
		{ "<leader>do", function() require("dap").step_over() end, desc = "Step over" },
		{ "<leader>dO", function() require("dap").step_out() end, desc = "Step out" },
		{ "<leader>dr", function() require("dap").repl.toggle() end, desc = "REPL" },
		{ "<leader>dl", function() require("dap").run_last() end, desc = "Run last" },
		{ "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
		{ "<leader>du", function() require("dapui").toggle() end, desc = "Toggle debug UI" },
		{ "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = { "n", "v" } },
		{ "<leader>dg", function() require("dap-go").debug_test() end, desc = "Debug Go test", ft = "go" },
	},
}
