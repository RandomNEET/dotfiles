# Navigation (Nushell does not expand zsh global aliases inside arguments)
alias .. = cd ..
alias ... = cd ../..
alias .... = cd ../../..
alias ..... = cd ../../../..

# Editors and file tools
alias vi = ^nvim
alias vim = ^nvim
alias G = ^rg
alias eza = ^eza --icons auto --color auto --git --group-directories-first --time-style=long-iso --header --hyperlink=auto
alias l = eza
alias ll = eza -l
alias la = eza -a
alias lla = eza -la
alias lt = eza --tree
alias fd = ^fd --hidden
alias fda = ^fd --no-ignore --absolute-path

# Zellij
alias za = ^zellij attach
alias zl = ^zellij list-sessions
alias zs = ^zellij --session
alias zkss = ^zellij kill-session
alias zksv = ^zellij kill-all-sessions --yes

# Git
alias g = ^git
alias ga = ^git add
alias gaa = ^git add --all
alias gam = ^git am
alias gama = ^git am --abort
alias gamc = ^git am --continue
alias gap = ^git apply
alias gapa = ^git add --patch
alias gapt = ^git apply --3way
alias gau = ^git add --update
alias gav = ^git add --verbose
alias gb = ^git branch
alias gbD = ^git branch --delete --force
alias gba = ^git branch --all
alias gbd = ^git branch --delete
alias gbl = ^git blame -w
alias gbm = ^git branch --move
alias gbnm = ^git branch --no-merged
alias gbr = ^git branch --remote
alias gbs = ^git bisect
alias gbsb = ^git bisect bad
alias gbsg = ^git bisect good
alias gbss = ^git bisect start
alias gc = ^git commit --verbose
alias gc! = ^git commit --verbose --amend
alias gcB = ^git checkout -B
alias gca = ^git commit --verbose --all
alias gca! = ^git commit --verbose --all --amend
alias gcam = ^git commit --all --message
alias gcan! = ^git commit --verbose --all --no-edit --amend
alias gcb = ^git checkout -b
alias gcf = ^git config --list
alias gcfu = ^git commit --fixup
alias gcl = ^git clone --recurse-submodules
alias gclean = ^git clean --interactive -d
alias gclf = ^git clone --recursive --shallow-submodules --filter=blob:none --also-filter-submodules
alias gcmsg = ^git commit --message
alias gcn = ^git commit --verbose --no-edit
alias gco = ^git checkout
alias gcor = ^git checkout --recurse-submodules
alias gcount = ^git shortlog --summary --numbered
alias gcp = ^git cherry-pick
alias gcpa = ^git cherry-pick --abort
alias gcpc = ^git cherry-pick --continue
alias gcs = ^git commit --gpg-sign
alias gcsm = ^git commit --signoff --message
alias gd = ^git diff
alias gdca = ^git diff --cached
alias gdcw = ^git diff --cached --word-diff
alias gds = ^git diff --staged
alias gdt = ^git diff-tree --no-commit-id --name-only -r
alias gdup = ^git diff '@{upstream}'
alias gdw = ^git diff --word-diff
alias gf = ^git fetch
alias gfa = ^git fetch --all --tags --prune
alias gfo = ^git fetch origin
alias ghh = ^git help
alias gignore = ^git update-index --assume-unchanged
alias gl = ^git pull
alias glg = ^git log --stat
alias glgg = ^git log --graph
alias glgga = ^git log --graph --decorate --all
alias glgm = ^git log --graph --max-count=10
alias glgp = ^git log --stat --patch
alias glo = ^git log --oneline --decorate
alias glog = ^git log --oneline --decorate --graph
alias gloga = ^git log --oneline --decorate --graph --all
alias gm = ^git merge
alias gma = ^git merge --abort
alias gmc = ^git merge --continue
alias gmff = ^git merge --ff-only
alias gms = ^git merge --squash
alias gmtl = ^git mergetool --no-prompt
alias gmtlvim = ^git mergetool --no-prompt --tool=vimdiff
alias gp = ^git push
alias gpd = ^git push --dry-run
alias gpf = ^git push --force-with-lease
alias gpf! = ^git push --force
alias gpod = ^git push origin --delete
alias gpr = ^git pull --rebase
alias gpra = ^git pull --rebase --autostash
alias gprav = ^git pull --rebase --autostash -v
alias gprv = ^git pull --rebase -v
alias gpu = ^git push upstream
alias gpv = ^git push --verbose
alias gr = ^git remote
alias gra = ^git remote add
alias grb = ^git rebase
alias grba = ^git rebase --abort
alias grbc = ^git rebase --continue
alias grbi = ^git rebase --interactive
alias grbo = ^git rebase --onto
alias grbs = ^git rebase --skip
alias grev = ^git revert
alias greva = ^git revert --abort
alias grevc = ^git revert --continue
alias grf = ^git reflog
alias grh = ^git reset
alias grhh = ^git reset --hard
alias grhk = ^git reset --keep
alias grhs = ^git reset --soft
alias grm = ^git rm
alias grmc = ^git rm --cached
alias grmv = ^git remote rename
alias grrm = ^git remote remove
alias grs = ^git restore
alias grset = ^git remote set-url
alias grss = ^git restore --source
alias grst = ^git restore --staged
alias gru = ^git reset --
alias grup = ^git remote update
alias grv = ^git remote --verbose
alias gsb = ^git status --short --branch
alias gsh = ^git show
alias gsi = ^git submodule init
alias gsps = ^git show --pretty=short --show-signature
alias gss = ^git status --short
alias gst = ^git status
alias gsta = ^git stash push
alias gstaa = ^git stash apply
alias gstall = ^git stash --all
alias gstc = ^git stash clear
alias gstd = ^git stash drop
alias gstl = ^git stash list
alias gstp = ^git stash pop
alias gsts = ^git stash show --patch
alias gstu = ^git stash push --include-untracked
alias gsu = ^git submodule update
alias gsw = ^git switch
alias gswc = ^git switch --create
alias gta = ^git tag --annotate
alias gts = ^git tag --sign
alias gunignore = ^git update-index --no-assume-unchanged
alias gwt = ^git worktree
alias gwta = ^git worktree add
alias gwtls = ^git worktree list
alias gwtmv = ^git worktree move
alias gwtrm = ^git worktree remove
alias lg = ^lazygit

# Git shortcuts requiring pipelines, command substitution, or environment changes
def --wrapped gdct [...args: string] {
    let revision = (^git rev-list --tags --max-count=1 | complete)
    if $revision.exit_code != 0 {
        error make {msg: ($revision.stderr | str trim)}
    }
    ^git describe --tags ($revision.stdout | str trim) ...$args
}

def --wrapped gpoat [...args: string] {
    ^git push origin --all
    if $env.LAST_EXIT_CODE == 0 {
        ^git push origin --tags ...$args
    }
}

def --wrapped gpristine [...args: string] {
    ^git reset --hard
    if $env.LAST_EXIT_CODE == 0 {
        ^git clean --force -dfx ...$args
    }
}

def --env grt [] {
    let root = (^git rev-parse --show-toplevel | complete)
    if $root.exit_code == 0 {
        cd ($root.stdout | str trim)
    }
}

def gtv [] {
    ^git tag | lines | sort --natural
}

def --wrapped gunwip [...args: string] {
    let commit = (^git log -1 --format=%s | complete)
    if $commit.exit_code != 0 {
        error make {msg: ($commit.stderr | str trim)}
    }
    if ($commit.stdout | str contains '--wip--') {
        ^git reset HEAD~1 ...$args
    }
}

def --wrapped gwipe [...args: string] {
    ^git reset --hard
    if $env.LAST_EXIT_CODE == 0 {
        ^git clean --force -df ...$args
    }
}
