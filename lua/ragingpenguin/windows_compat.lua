-- Windows compatibility utilities for path and shell handling

local M = {}

-- Detect if running on Windows
function M.is_windows()
    return vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1
end

-- Normalize path to use forward slashes (Neovim prefers this)
function M.normalize_path(path)
    if not path then return "" end
    if M.is_windows() then
        return path:gsub("\\", "/")
    end
    return path
end

-- Get home directory, normalized
function M.get_home()
    local home = os.getenv("HOME")
    if home and home ~= "" then return M.normalize_path(home) end

    home = os.getenv("USERPROFILE")
    if home and home ~= "" then return M.normalize_path(home) end

    -- Fallback: construct from HOMEDRIVE + HOMEPATH (Windows cmd/PowerShell)
    local drive = os.getenv("HOMEDRIVE") or ""
    local path = os.getenv("HOMEPATH") or ""
    if drive ~= "" and path ~= "" then
        return M.normalize_path(drive .. path)
    end

    -- Hardcoded fallback for this user
    return "C:/Users/Eflin"
end

-- Get config directory, normalized
function M.get_config_dir()
    return M.normalize_path(vim.fn.stdpath("config"))
end

-- Get data directory, normalized
function M.get_data_dir()
    return M.normalize_path(vim.fn.stdpath("data"))
end

-- Setup shell for Windows
function M.setup_shell()
    if not M.is_windows() then
        return
    end

    -- Try to use bash (Git Bash) if available
    local bash_path = "C:/Program Files/Git/bin/bash.exe"
    if vim.fn.executable(bash_path) == 1 then
        vim.opt.shell = bash_path
        vim.opt.shellcmdflag = "-c"
    else
        -- Fall back to cmd.exe
        vim.opt.shell = "cmd.exe"
        vim.opt.shellcmdflag = "/s /c"
        vim.opt.shellquote = "\""
        vim.opt.shellxquote = "\""
    end

    vim.opt.shellslash = true
end

return M
