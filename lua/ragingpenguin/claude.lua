-- Run the Claude Code and OpenCode CLIs in toggleable terminal splits.
--   <leader>cc  (normal)   toggle the Claude split       (:Claude)
--   <leader>op  (normal)   toggle the OpenCode split     (:OpenCode)
--   <C-q>       (terminal) hide the split, the session keeps running
--   <C-\><C-n>  (terminal) drop to normal mode to scroll/yank output

local env = require("ragingpenguin.environment")

local M = {}

-- Each tool gets its own buffer and window, so their sessions are independent
local function create_terminal(name, command, key)
    local state = { buf = nil, win = nil }
    local toggle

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

    function toggle()
        if win_valid() then
            vim.api.nvim_win_hide(state.win)
            state.win = nil
            return
        end

        open_window()

        if buf_valid() then
            -- Reattach to the running session
            vim.api.nvim_win_set_buf(state.win, state.buf)
        else
            local exe = env.find_executable(command)
            if not exe then
                vim.api.nvim_win_close(state.win, true)
                state.win = nil
                vim.notify(command .. " executable not found", vim.log.levels.ERROR)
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
            vim.keymap.set("t", "<C-q>", toggle, { buffer = state.buf, desc = "Hide " .. name })
        end

        vim.cmd("startinsert")
    end

    vim.keymap.set("n", key, toggle, { desc = "Toggle " .. name })
    vim.api.nvim_create_user_command(name, toggle, {})

    -- Re-enter terminal mode when switching back into this window
    vim.api.nvim_create_autocmd("WinEnter", {
        callback = function()
            if buf_valid() and vim.api.nvim_get_current_buf() == state.buf then
                vim.cmd("startinsert")
            end
        end,
    })

    return toggle
end

M.toggle = create_terminal("Claude", "claude", "<leader>cc")
M.toggle_opencode = create_terminal("OpenCode", "opencode", "<leader>op")

return M
