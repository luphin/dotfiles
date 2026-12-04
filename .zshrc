# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# Add doom emcas to the Path
export PATH=$HOME/.config/emacs/bin:$PATH

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
## ZSH_THEME="powerlevel10k/powerlevel10k"
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"
# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
## [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# History setup 
HISTFILE=$HOME/.zhistory
SAVEHIST=50000
HISTSIZE=50000   # must be >= SAVEHIST
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify
setopt hist_ignore_space   # commands starting with a space are not saved

# Completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# -- FZF -- 
# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)
# Open fzg in tmux popup if on tmux, otherwise use --height mode
export FZF_DEFAULT_OPTS='--height 40% --tmux bottom,40% --layout reverse --border top'

# -- pnpm --
export PNPM_HOME=$HOME/Library/pnpm
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# -- fnm (fast node manager) --
eval "$(fnm env --use-on-cd --shell zsh)"

# -- Zoxide --
eval "$(zoxide init zsh)"

# -- pyenv -- link https://github.com/pyenv/pyenv?tab=readme-ov-file#getting-pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
# Shims only instead of `pyenv init` (~50ms -> 0ms). install/global/local and
# .python-version keep working; only `pyenv shell` is unavailable.
# Run `pyenv rehash` after installing a version/package that adds CLI tools.
export PATH="$PYENV_ROOT/shims:$PATH"

# -- kubernetes - kibectl  autocomplete -- 
# Cached: regenerated only when the kubectl binary changes (~30ms saved)
# Skipped when kubectl isn't installed (it lives in Brewfile.extras)
if (( $+commands[kubectl] )); then
  _kubectl_comp=$HOME/.cache/zsh/_kubectl
  if [[ ! -s $_kubectl_comp || ${commands[kubectl]} -nt $_kubectl_comp ]]; then
    mkdir -p ${_kubectl_comp:h} && kubectl completion zsh >| $_kubectl_comp
  fi
  source $_kubectl_comp
  unset _kubectl_comp
fi

# -- bun --
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"


# -- privacy for llms--
## On Claude this config dishable remote-control
export DO_NOT_TRACK=1              # Claude Code, Bun, Supabase
export DISABLE_ERROR_REPORTING=1   # Claude Code (Sentry)
export WRANGLER_SEND_METRICS=false # Cloudefare
export ASTRO_TELEMETRY_DISABLED=1
#export NEXT_TELEMETRY_DISABLED=1
export VERCEL_TELEMETRY_DISABLED=1

# alias
## -- Eza --
# alias ls='eza --group-directories-first --icons=auto --color=auto'
### Long views
alias l='eza -blF --git --header --group-directories-first --icons=auto --color=auto'
alias ll='eza -la --git --header --octal-permissions --group-directories-first --icons=auto --color=auto'
alias la='eza -la --git --header --group-directories-first --icons=auto --color=auto'
alias lm='eza -l --git --header --sort=modified --reverse --group-directories-first --icons=auto --color=auto'
### Compact and specialist views
alias l1='eza --oneline --group-directories-first --icons=auto --color=auto'
alias lt='eza --tree --level=2 --group-directories-first --icons=auto --color=auto'
alias l.='eza -a --oneline --color=never | grep -E "^\."'

## -- Web-search --
typeset -A SEARCH_ENGINES
SEARCH_ENGINES=(
  google   "https://www.google.com/search?q="
	ddg "https://www.duckduckgo.com/?q="
  youtube  "https://www.youtube.com/results?search_query="
  github  "https://github.com/search?q="
  stackoverflow  "https://stackoverflow.com/search?q="
  mozilla "https://developer.mozilla.org/en-US/search?q="
	archlinux "https://wiki.archlinux.org/index.php?search="
)
# ----------------------------------------
_search() {
  local url="${SEARCH_ENGINES[$1]}"
  shift
  local query="${(j:+:)@}"   # join words with +
  open "${url}${query}" >/dev/null 2>&1   # macOS: 'open`, linux: 'xdg-open'
}

for key in ${(k)SEARCH_ENGINES}; do
  alias $key="_search $key"
done

## -- jupiter --
alias jup='podman compose -f ~/Developer/jupyter/docker-compose.yml up -d && open "http://127.0.0.1:8888/lab?token=$(grep JUPYTER_TOKEN ~/Developer/jupyter/.env | cut -d= -f2)"'

## -- tmux --
# Project picker: switch to / create a tmux session (prefix + f inside tmux)
alias ts="~/.config/tmux/sessionizer.sh"
