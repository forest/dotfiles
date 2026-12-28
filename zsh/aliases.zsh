# Elixir
alias im='iex -S mix'
alias m='mix'
alias mf='mix format'
alias mr='mix run'
alias mt='mix test'
alias mtf='mix test --only focus:true'
alias mtw='mix test.interactive '
alias mtws='mix test.interactive --stale'
alias mps='mix phx.server'
alias mpsd='iex --dbg pry -S mix phx.server'
alias mpsl='iex --name app@127.0.0.1 --cookie mycookie -S mix phx.server'
alias mdg='mix deps.get && mix deps.unlock --unused'
alias mc='mix compile'
alias mqc='mix qc'
alias mci='mix ci'
alias mcov='mix coveralls.html && open ./cover/excoveralls.html'
alias mce='mix credo explain'

# livebook
alias notebooks='livebook server --home ~/code/notebooks'
alias livebookup='mix escript.install hex livebook'

# git
# aliases on top of https://github.com/davidde/git#aliases-cheatsheet
alias gdc='git diff --cached'
alias gpc='git push origin "$(git branch --show-current)"'
alias gs='git status -sb'
alias gstp='git stash pop'
alias gl="git log --graph --all --pretty='format:%C(auto)%h %C(cyan)%ar %C(auto)%d %C(magenta)%an %C(auto)%s'"
alias lg='lazygit'
alias gcon='git checkout next'

# git-town
alias gnf='git hack'
alias gaf='git append'
alias gsy='git sync && git push origin'
alias gor='git-town repo'

# worktrunk
alias wnf='wt switch --create'
alias waf='wt switch --create --base=@'
wsy() {
    git fetch
    local branch=$(git branch --show-current)
    local default=$(wt config state default-branch)
    if git show-ref --verify --quiet "refs/remotes/origin/$branch"; then
        git rebase "origin/$default" && git push
    elif [ -n "$(git config "branch.$branch.remote")" ]; then
        echo "Remote deleted — cleaning up $branch"
        wt remove @ && wt switch ^
    else
        git rebase "origin/$default" && git push --set-upstream origin "$branch"
    fi
}

# DANGER! Only run these if you are sure you want to delete unmerged branches.
# delete all local merged branches
alias gdlm='git branch --merged | egrep -v "(^\*|main|master|develop)" | xargs git branch -D'
# delete all local branches (merged and unmerged).
alias gdla='git branch | egrep -v "(^\*|main|master|develop)" | xargs git branch -D'

# alias pubkey="pbcopy < ~/.ssh/id_rsa.pub"
# alias p="cd $PROJECTS"

# alias
alias de='zed $HOME/dotfiles' # dotfiles edit

# random
alias myip='curl ifconfig.me'
alias hosts='sudo zed /private/etc/hosts'
alias tarx='tar xzvf '

# make
alias m='make'

# postgresql
# Upgrading: https://mattbrictson.com/blog/postgres-17-homebrew
alias pgst='brew services start postgresql@17'
alias pgsp='brew services stop postgresql@17'

# mysql
alias msst='brew services start mysql'
alias mssp='brew services stop mysql'

# php
alias phpstart='brew services start php@8.3'
alias phpstop='brew services stop php@8.3'

# list (ls)
alias ls='eza'
alias ll='eza -l'
alias l='eza -l -F'
alias la='eza -all --long --header --git --no-user'
alias lt='eza --header --no-filesize --no-git --no-user --no-time --no-permissions --tree --git-ignore'
alias lta='eza --long --header --git --no-user --tree --git-ignore'

# amp
# --remote-control-terminal --desktop
alias amp-runner='amp --no-tui --runner-id local --amp-env'
alias amp-runner-global='amp --no-tui --runner-id local --discover-dirs --amp-env'
