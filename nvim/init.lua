vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.autoread = true

if vim.g.vscode then
	local vscode = require("vscode")
	vim.g.mapleader = " "

	-- Search / Files
	vim.keymap.set("n", "<leader>ff", function()
		vscode.action("workbench.action.quickOpen")
	end)
	vim.keymap.set("n", "<leader>fg", function()
		vscode.action("workbench.action.findInFiles")
	end)
	vim.keymap.set("n", "<leader>fs", function()
		vscode.action("workbench.action.showAllSymbols")
	end)
	vim.keymap.set("n", "<leader>fr", function()
		vscode.action("workbench.action.openRecent")
	end)
	vim.keymap.set("n", "<leader>ga", function()
		vscode.action("workbench.action.showCommands")
	end)

	-- LSP-like navigation
	vim.keymap.set("n", "gd", function()
		vscode.action("editor.action.revealDefinition")
	end)
	vim.keymap.set("n", "gD", function()
		vscode.action("editor.action.revealDeclaration")
	end)
	vim.keymap.set("n", "gi", function()
		vscode.action("editor.action.goToImplementation")
	end)
	vim.keymap.set("n", "gr", function()
		vscode.action("editor.action.referenceSearch.trigger")
	end)
	vim.keymap.set("n", "gT", function()
		vscode.action("editor.action.goToTypeDefinition")
	end)
	vim.keymap.set("n", "K", function()
		vscode.action("editor.action.showHover")
	end)

	-- Code actions / refactor / format
	vim.keymap.set("n", "<leader>ca", function()
		vscode.action("editor.action.quickFix")
	end)
	vim.keymap.set("n", "<leader>rn", function()
		vscode.action("editor.action.rename")
	end)
	vim.keymap.set("n", "<leader>f", function()
		vscode.action("editor.action.formatDocument")
	end)
	vim.keymap.set("n", "<leader>oi", function()
		vscode.action("editor.action.organizeImports")
	end)

	-- Diagnostics
	vim.keymap.set("n", "]d", function()
		vscode.action("editor.action.marker.next")
	end)
	vim.keymap.set("n", "[d", function()
		vscode.action("editor.action.marker.prev")
	end)
	vim.keymap.set("n", "gl", function()
		vscode.action("editor.action.showHover")
	end)

	-- Project / Windows / Terminal
	vim.keymap.set("n", "<leader>e", function()
		vscode.action("workbench.view.explorer")
	end)
	vim.keymap.set("n", "<leader>tt", function()
		vscode.action("workbench.action.terminal.toggleTerminal")
	end)
	vim.keymap.set("n", "<leader>zz", function()
		vscode.action("workbench.action.toggleZenMode")
	end)
	vim.keymap.set("n", "<leader><CR>", function()
		vscode.action("workbench.action.focusActiveEditorGroup")
	end)

	-- Tabs/Editors
	vim.keymap.set("n", "<S-l>", function()
		vscode.action("workbench.action.nextEditor")
	end)
	vim.keymap.set("n", "<S-h>", function()
		vscode.action("workbench.action.previousEditor")
	end)

	-- Run / Debug
	vim.keymap.set("n", "<leader>rr", function()
		vscode.action("workbench.action.debug.rerun")
	end)
	vim.keymap.set("n", "<leader>rl", function()
		vscode.action("workbench.action.debug.run")
	end)
	vim.keymap.set("n", "<leader>rd", function()
		vscode.action("workbench.action.debug.start")
	end)
	vim.keymap.set("n", "<leader>rs", function()
		vscode.action("workbench.action.debug.stop")
	end)

	-- Navigation
	vim.keymap.set("n", "<C-o>", function()
		vscode.action("workbench.action.navigateBack")
	end)
	vim.keymap.set("n", "<C-i>", function()
		vscode.action("workbench.action.navigateForward")
	end)

	-- Signature help
	vim.keymap.set("n", "<C-k>", function()
		vscode.action("editor.action.triggerParameterHints")
	end)

	-- Vim QoL
	vim.keymap.set("n", "n", "nzzzv")
	vim.keymap.set("n", "N", "Nzzzv")
	vim.keymap.set("n", "J", "mzJ`z")
else
	require("config.lazy")
end
