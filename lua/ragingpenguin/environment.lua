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
        config_user = "work_user",
        runtimepath_prefix = "",
    },
}

local function detect_environment()
    local home = get_home()
    if home:match("Eflin") then
        return "WIN"
    elseif home:match("Josh") then
        return "ARCH"
    end
    return "WIN"
end

local env = detect_environment()
local config = physical_environment[env]

return {
    current_env = env,
    config = config,
    physical_environment = physical_environment,
    get_home = get_home,
}
