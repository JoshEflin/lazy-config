local function open_claude_split()
    vim.cmd("rightbelow vnew")
    vim.cmd("terminal claude")
    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>ai", open_claude_split, { noremap = true, silent = true, desc = "Open Claude in split" })

vim.api.nvim_create_user_command("Claude", open_claude_split, {})
