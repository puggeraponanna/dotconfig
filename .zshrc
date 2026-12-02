eval "$(/opt/homebrew/bin/brew shellenv)"
 
export EDITOR=nvim
export VISUAL=nvim

alias vim=nvim

# Completions
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C
fi

# fzf configurations
eval "$(fzf --zsh)"
export FZF_DEFAULT_COMMAND='fd --hidden --strip-cwd-prefix --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"
export FZF_DEFAULT_OPTS="--color=fg:-1,bg:-1,hl:blue
	--color=fg+:-1:reverse,bg+:-1:reverse,hl+:blue:reverse
	--color=border:black,header:green,gutter:-1
	--color=spinner:green,info:yellow
	--color=pointer:yellow,marker:red,prompt:magenta"
_fzf_compgen_path() {
  fd --hidden --exclude ".git" . "$1"
}

_fzf_compgen_dir() {
  fd --type d --hidden --exclude ".git" . "$1"
}

export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

_fzf_comprun() {
    local command=$1
    shift

    case "${command}" in
        cd)           fzf --preview 'eza --tree --color=always {} | head -200' "${@}" ;;
        export|unset) fzf --preview "eval 'echo \$'{}" "${@}" ;;
        ssh)          fzf --preview 'dig {}' "${@}" ;;
        *)            fzf --preview 'bat -n --color=always --line-range :500 {}' "${@}" ;;
    esac
}

# eza configurations
alias ls="eza --color=always --git --no-filesize --icons=always --no-time --no-user --no-permissions"

source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
eval "$(starship init zsh)"

# rust to path
export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"

# haskell to path
export PATH="$HOME/.ghcup/bin:$PATH"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Added by Antigravity IDE
export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH"

bindkey -v

# Reset cursor shape to terminal default on returning to prompt
_reset_cursor_on_prompt() {
    printf '\033[ q'
}
precmd_functions+=(_reset_cursor_on_prompt)

# Doom Emacs
export PATH="$HOME/.config/emacs/bin:$PATH"

# llvm
export PATH="$PATH:$HOMEBREW_PREFIX/opt/llvm/bin"
