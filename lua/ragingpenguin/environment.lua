local function get_home()
    return os.getenv("HOME") or os.getenv("USERPROFILE") or ""
end

local physical_environment = {
    ARCH = {
        config_user = "Josh",
        runtimepath_prefix = "/home/Josh/.opam/default/share/ocp-indent/vim",
    },
    WIN = {
        config_user = "Eflin",
        runtimepath_prefix = "",
    },
    WORK = {
        config_user = "Jeflin",
        runtimepath_prefix = "",
    },
}

local function detect_environment()
    local home = get_home()
    if home:match("Jeflin") then
        return "WORK"
    elseif home:match("Eflin") then
        return "WIN"
    elseif home:match("Josh") then
        return "ARCH"
    end
    return "WIN"
end

local function is_windows()
    return vim.fn.has("win32") == 1
end

-- Resolve an executable from PATH, falling back to the usual install dirs
-- (Neovim launched from a shortcut may not inherit the full PATH).
local function find_executable(name)
    local exe = vim.fn.exepath(name)
    if exe ~= "" then
        return exe
    end
    local suffix = is_windows() and ".exe" or ""
    for _, dir in ipairs({ "/.local/bin/", "/.opencode/bin/" }) do
        local candidate = get_home() .. dir .. name .. suffix
        if vim.fn.executable(candidate) == 1 then
            return candidate
        end
    end
    return nil
end

local env = detect_environment()
local config = physical_environment[env]

return {
    current_env = env,
    config = config,
    physical_environment = physical_environment,
    get_home = get_home,
    is_windows = is_windows,
    find_executable = find_executable,
}
