# Forest's Dotfiles

I :heart: dotfiles.

## About

I use native Zsh on macOS with Starship, fzf, and Git shortcuts from `zsh/git`.
[Mise](https://mise.jdx.dev/bootstrap.html) manages dotfiles and development tools.
Homebrew manages system packages and applications.

## Whats in it?

- Defaults for vim, tmux, git, iex, psql, and zsh shell.
- Version management for elixir, erlang, ruby, node, etc (via. mise)
- Lots of aliases for common commands.
- Installation software via [homebrew](https://brew.sh/). See Brewfile.
- [Starship](https://starship.rs/) terminal prompt configuration.
- [Hammerspoon](https://www.hammerspoon.org/) configuration for macOS automation.
- [Dash](https://kapeli.com/dash) settings for offline docs and code snippets.
- [iTerm](https://iterm2.com/) themes
- [Nerd Fonts](https://www.nerdfonts.com/)

## Install

On a new Mac, clone this repository into `~/dotfiles` and run `./bootstrap.sh` there.
The script installs Homebrew, Git, and mise if needed, trusts `mise.toml`, and runs `mise bootstrap`.
Run `./set-defaults.sh` separately for my macOS defaults.

From `~/dotfiles`, preview or repeat setup with a version of mise that supports bootstrap hooks:

```sh
mise trust mise.toml
mise bootstrap --dry-run
mise bootstrap
```

Mise links dotfiles, installs missing Brewfile packages without upgrading existing ones,
then installs the tools in `mise/config.toml`. To change only links, edit `[dotfiles]` in
`mise.toml`, preview with `./install --dry-run`, then run `./install` and `mise dot status`.
If a regular file or directory blocks a link, review its contents and move it aside before you retry.

After linking, review `mise/code.toml` and run `mise trust ~/code/.mise.toml` once.
Mise reads the 1Password pipe at `~/code/.env.local` only in `~/code` and its subdirectories.
Leaving that tree restores the previous environment.

## Most Frequently Used Commands

### Git

- `gcom` - check out the default branch
- `gib` - set the integration branch (defaults to `main`)
- `gnf` - create a new feature branch based on the integration branch
- `gsy` - sync branch with upstream integration branch and push to origin
- `gpl` - pull
- `gpc` - push the current branch to origin

```mermaid
flowchart TD
    CLONE[Clone Repo]
    DEVELOP[Checkout develop branch \n <code>> gcod</code>]
    INTEGRATION[Configure integration branch \n <code>> gib develop gibd </code>]
    FEAT[Create a Feature branch \n <code>> gnf TK-421-my-feature-name </code>]
    COMMIT[Commit some code \n <code>> git commit ... </code>]
    SYNC[Push code upstream, sync with integration branch \n <code>> gsy </code>]
    PR_EXISTS?{PR Exists?}
    PR[Create a PR, maybe a draft]
    MERGE_CONFLICTS?{Merge conflicts?}
    RESOLVE_MERGE[Resolve merge conflicts]
    FEATURE_COMPLETE?{Is the feature \n complete?}


    CLONE  --> DEVELOP  --> INTEGRATION --> FEAT --> COMMIT --> SYNC --> PR_EXISTS?

    PR_EXISTS? -->|no| PR -->|keep going| COMMIT
    PR_EXISTS? -->|yes| MERGE_CONFLICTS?

    MERGE_CONFLICTS? -->|no| FEATURE_COMPLETE?
    MERGE_CONFLICTS? -->|yes| RESOLVE_MERGE -->|run again, stopped due to conflict| SYNC

    FEATURE_COMPLETE? -->|yes| DONE
    FEATURE_COMPLETE? -->|no, keep going| COMMIT
```

### Elixir

- `im` - run app in iex
- `mtw` - run tests in watch mode
- `mtws` - run tests in watch mode, only rerun stale tests
- `mps` - run the Phoenix server
- `mdg` - get mix dependencies
- `mqc` - run the quick check mix task alias
- `mcov` - run tests with coverage and open the results
- `notebooks` - start [Livebook](https://livebook.dev/)

### Other

- `de` - edit these dotfiles
- [fzf](https://github.com/junegunn/fzf) - command-line fuzzy finder (ctrl-r)
- `pgst` - start postgres db
- `pgsp` - stop postgres db
