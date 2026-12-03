-- Run the Claude Code CLI in a toggleable terminal split.
--   <leader>cc  (normal)   toggle the Claude split
--   <C-q>       (terminal) hide the Claude split, Claude keeps running
--   <C-\><C-n>  (terminal) drop to normal mode to scroll/yank output
--   :Claude                same as <leader>cc

local env = require("ragingpenguin.environment")

local M = {}

local state = { buf = nil, win = nil }

local function win_valid()
    return state.win and vim.api.nvim_win_is_valid(state.win)
end

local function buf_valid()
    return state.buf and vim.api.nvim_buf_is_valid(state.buf)
end

local function open_window()
    vim.cmd("botright vsplit")
    state.win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_width(state.win, math.floor(vim.o.columns * 0.4))
    vim.wo[state.win].number = false
    vim.wo[state.win].relativenumber = false
    vim.wo[state.win].signcolumn = "no"
    vim.wo[state.win].colorcolumn = ""
end

function M.toggle()
    if win_valid() then
        vim.api.nvim_win_hide(state.win)
        state.win = nil
        return
    end

    open_window()

    if buf_valid() then
        -- Reattach to the running Claude session
        vim.api.nvim_win_set_buf(state.win, state.buf)
    else
        local exe = env.find_executable("claude")
        if not exe then
            vim.api.nvim_win_close(state.win, true)
            state.win = nil
            vim.notify("claude executable not found on PATH or in ~/.local/bin", vim.log.levels.ERROR)
            return
        end

        state.buf = vim.api.nvim_create_buf(false, true)
        vim.api.nvim_win_set_buf(state.win, state.buf)
        vim.fn.jobstart({ exe }, {
            term = true,
            cwd = vim.fn.getcwd(),
            on_exit = function()
                vim.schedule(function()
                    if win_valid() then
                        pcall(vim.api.nvim_win_close, state.win, true)
                    end
                    if buf_valid() then
                        pcall(vim.api.nvim_buf_delete, state.buf, { force = true })
                    end
                    state.win, state.buf = nil, nil
                end)
            end,
        })
        vim.bo[state.buf].bufhidden = "hide"
        vim.keymap.set("t", "<C-q>", M.toggle, { buffer = state.buf, desc = "Hide Claude" })
    end

    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>cc", M.toggle, { desc = "Toggle Claude" })
vim.api.nvim_create_user_command("Claude", M.toggle, {})

-- Re-enter terminal mode when switching back into the Claude window
vim.api.nvim_create_autocmd("WinEnter", {
    callback = function()
        if buf_valid() and vim.api.nvim_get_current_buf() == state.buf then
            vim.cmd("startinsert")
        end
    end,
})

return M
