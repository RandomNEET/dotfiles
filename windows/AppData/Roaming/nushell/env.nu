# 编辑器与分页器
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"
$env.LESS = "-R -i --wheel-lines=3"

# ripgrep
$env.RIPGREP_CONFIG_PATH = ($env.APPDATA | path join "ripgrep" "ripgreprc")

# fzf 搜索与预览
$env.FZF_DEFAULT_OPTS_FILE = ($env.APPDATA | path join "fzf" "fzfrc")
$env.FZF_DEFAULT_COMMAND = "fd --type f --strip-cwd-prefix"
$env.FZF_CTRL_R_OPTS = "--sort --exact"
$env.FZF_CTRL_T_OPTS = "--preview 'bat --color=always --style=numbers --line-range=:500 {}'"
$env.FZF_ALT_C_OPTS = "--preview 'eza --tree --color=always --level=3 {}'"

# Yazi 文件类型检测
$env.YAZI_FILE_ONE = ($env.USERPROFILE | path join 'scoop/apps/git/current/usr/bin/file.exe')

# Shell 集成缓存
let generated = $nu.default-config-dir | path join generated
mkdir $generated

for tool in [
  [name args];
  [mise [activate nu]]
  [starship [init nu]]
  [zoxide [init nushell]]
  [fzf [--nushell]]
] {
  let target = $generated | path join $"($tool.name).nu"
  let exe = which $tool.name | get -o 0.path | default ''
  if $exe == '' {
    if not ($target | path exists) { '# 待安装' | save $target }
    continue
  }

  # Scoop 更新时 shim 路径可能保持不变
  let shim = $exe | path parse | upsert extension shim | path join
  let binary = if ($shim | path exists) {
    open --raw $shim | parse --regex 'path\s*=\s*"(?<exe>[^"]+)"' | get -o 0.exe | default $exe
  } else {
    $exe
  }
  let info = ls -l ($binary | path expand) | first
  let stamp = [$info.name $info.modified $info.size $tool.args] | to nuon | hash sha256
  let header = $"# ($stamp)"
  if ($target | path exists) and ((open --raw $target | lines | get -o 0) == $header) {
    continue
  }

  let result = run-external $exe ...$tool.args | complete
  if $result.exit_code == 0 and ($result.stdout | str trim | is-not-empty) {
    let tmp = $"($target).($nu.pid).tmp"
    $"($header)\n($result.stdout)" | save -f $tmp
    mv -f $tmp $target
  } else {
    print -e $"($tool.name) 初始化失败 ($result.stderr)"
    if not ($target | path exists) { '# 待重试' | save $target }
  }
}
