local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
  config.default_prog = { "nu.exe" }

  config.launch_menu = {
    { label = "Nushell", args = { "nu.exe" } },
    { label = "PowerShell", args = { "powershell.exe", "-NoLogo" } },
    { label = "Command Prompt", args = { "cmd.exe" } },
  }

  -- 读取 ~/.ssh/config
  config.ssh_domains = wezterm.default_ssh_domains()
end

return M
