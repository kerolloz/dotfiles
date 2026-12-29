# --- ENABLE POWERLEVEL10K INSTANT PROMPT ---
# This must stay at the very top of this file!
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Define the OMZ path
export ZSH="$HOME/.oh-my-zsh"

ZSH_CUSTOM="$ZSH/custom"

# Homebrew's prefix, for the two zsh packages in the Brewfile. `brew shellenv`
# has usually exported it already; ask brew only when it has not.
_brew_prefix="${HOMEBREW_PREFIX:-}"
if [[ -z "$_brew_prefix" ]] && command -v brew >/dev/null 2>&1; then
  _brew_prefix="$(brew --prefix)"
fi

# Extra completions. Oh My Zsh runs compinit, so FPATH is set before it loads.
if [[ -n "$_brew_prefix" && -d "$_brew_prefix/share/zsh-completions" ]]; then
  FPATH="$_brew_prefix/share/zsh-completions:${FPATH}"
fi

# --- OH MY ZSH CONFIGURATION ---
# install.sh clones Oh My Zsh and Powerlevel10k. Nothing is downloaded from
# here: a shell that starts without them still works, with a plain prompt.
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  # Set the theme to Powerlevel10k when it is there
  if [[ -d "$ZSH_CUSTOM/themes/powerlevel10k" ]]; then
    ZSH_THEME="powerlevel10k/powerlevel10k"
  else
    ZSH_THEME=""
  fi

  # Add your plugins
  plugins=(git)

  # Load Oh My Zsh
  source "$ZSH/oh-my-zsh.sh"

  # --- LOAD POWERLEVEL10K SETTINGS ---
  # This loads your personal prompt styling
  if [[ -n "$ZSH_THEME" && -f ~/.p10k.zsh ]]; then source ~/.p10k.zsh; fi
else
  print -u2 "personal.zsh: Oh My Zsh is not at $ZSH; run install.sh from the dotfiles repo."
fi

# Autosuggestions, unless the machine's own .zshrc has already loaded them.
if [[ -n "$_brew_prefix" ]] && (( ! ${+functions[_zsh_autosuggest_start]} )); then
  _zas="$_brew_prefix/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  [[ -f "$_zas" ]] && source "$_zas"
  unset _zas
fi
unset _brew_prefix

# --- YOUR PERSONAL ALIASES & EXPORTS GO BELOW ---
# Only alias a replacement when it is installed, so a bare machine still works.
if command -v lsd >/dev/null 2>&1; then alias ls="lsd"; fi
alias ll="ls -la"

# tailscaled runs in userspace mode from a LaunchAgent with its own socket, not /var/run.
if [[ -d "$HOME/.local/share/tailscale" ]]; then
  alias tailscale="tailscale --socket=$HOME/.local/share/tailscale/tailscaled.sock"
fi

if command -v nvim >/dev/null 2>&1; then
  alias vi="nvim"
  alias vim="nvim"
fi
if command -v bat >/dev/null 2>&1; then alias cat="bat"; fi

# Runtimes (Node, Bun, Go) come from mise; versions are in ~/.config/mise/conf.d/personal.toml.
# Skipped when the machine's own .zshrc has already activated mise.
if command -v mise >/dev/null 2>&1 && [[ -z "$MISE_SHELL" ]]; then
  eval "$(mise activate zsh)"
fi
