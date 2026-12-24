# 启动与编辑器
$env.config.show_banner = false
$env.config.buffer_editor = "nvim"

# Vi 模式与光标
$env.config.edit_mode = "vi"
$env.config.cursor_shape.vi_insert = "line"
$env.config.cursor_shape.vi_normal = "block"
$env.PROMPT_INDICATOR_VI_INSERT = ""
$env.PROMPT_INDICATOR_VI_NORMAL = "❮ "

# 命令补全
$env.config.completions.algorithm = "fuzzy"
$env.config.completions.case_sensitive = false
$env.config.completions.quick = true
$env.config.completions.partial = true
$env.config.completions.use_ls_colors = true

# 命令历史
$env.config.history.file_format = "sqlite"
$env.config.history.max_size = 100_000
$env.config.history.sync_on_enter = true
$env.config.history.isolation = false

# 禁用 OSC 133 避免 WezTerm 滚动异常
if ($env.TERM_PROGRAM? == "WezTerm") {
  $env.config.shell_integration.osc133 = false
}

# Vi 模式快捷键
$env.config.keybindings ++= [
  {
    name: vi_normal_fzf_history
    modifier: none
    keycode: "char_/"
    mode: vi_normal
    event: {
      send: executehostcommand
      cmd: r#'
        let selected = (
          history
          | get command
          | reverse
          | uniq
          | str join (char -i 0)
          | with-env { FZF_DEFAULT_OPTS: $"($env.FZF_DEFAULT_OPTS? | default '') ($env.FZF_CTRL_R_OPTS? | default '')" } {
              ^fzf --scheme=history --bind=ctrl-r:toggle-sort --highlight-line +m --read0 --query (commandline)
            }
          | str trim
        );
        if ($selected | is-not-empty) {
          commandline edit --replace $selected
        }
      '#
    }
  }
  {
    name: vi_insert_accept_hint
    modifier: control
    keycode: char_e
    mode: vi_insert
    event: {
      until: [
        { send: HistoryHintComplete }
        { edit: MoveToLineEnd }
      ]
    }
  }
  {
    name: vi_insert_accept_hint_word
    modifier: alt
    keycode: char_f
    mode: vi_insert
    event: {
      until: [
        { send: HistoryHintWordComplete }
        { edit: MoveWordRight }
      ]
    }
  }
  {
    name: vi_insert_pipe_rg
    modifier: alt
    keycode: char_g
    mode: vi_insert
    event: {
      edit: InsertString
      value: " | rg "
    }
  }
]

# Shell 集成
use generated/mise.nu
use generated/starship.nu
use generated/zoxide.nu [z zi]
source generated/fzf.nu

# 主题与自定义命令
source catppuccin_mocha.nu
source functions.nu
source aliases.nu
