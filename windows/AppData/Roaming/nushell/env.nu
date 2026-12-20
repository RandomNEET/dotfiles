# Editor and pager
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"
$env.LESS = "-R -i --wheel-lines=3"

# CLI config paths
$env.RIPGREP_CONFIG_PATH = ($env.APPDATA | path join "ripgrep" "ripgreprc")
$env.FZF_DEFAULT_OPTS_FILE = ($env.APPDATA | path join "fzf" "fzfrc")

# FZF widget options
$env.FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix"
$env.FZF_CTRL_R_OPTS = "--sort --exact"
$env.FZF_CTRL_T_OPTS = "--preview 'bat --color=always --style=numbers --line-range=:500 {}'"
$env.FZF_ALT_C_OPTS = "--preview 'eza --tree --color=always --level=3 {}'"
