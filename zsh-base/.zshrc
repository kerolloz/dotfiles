# Base ~/.zshrc for machines where nothing else manages the shell.
# install.sh links this only when no ~/.zshrc exists. On an employer-managed
# machine their .zshrc stays in place and sources personal.zsh instead.

# Homebrew (Apple Silicon, then Linux). Must come first: later lines need its PATH.
for _brew in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  if [ -x "$_brew" ]; then eval "$("$_brew" shellenv)"; fi
done
unset _brew

# Personal layer: Oh My Zsh, Powerlevel10k, completions, autosuggestions, aliases, runtimes.
[ -f "$HOME/.config/zsh/personal.zsh" ] && source "$HOME/.config/zsh/personal.zsh"

# Machine-local additions (untracked): work PATHs, tokens, employer tooling.
if [ -f "$HOME/.zshrc.local" ]; then source "$HOME/.zshrc.local"; fi
