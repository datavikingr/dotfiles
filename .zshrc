#$HOME/dotfiles/.config/scripts/pokemonbattle.sh
#$HOME/.config/scripts/hackerlogin.sh

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# wayland
export ELECTRON_OZONE_PLATFORM_HINT=wayland

# gtk
export GTK_THEME=Catppuccin-Mocha-Mauve

# config path
export PATH="$HOME/.local/bin:$HOME/.config/scripts:$PATH"

for p in "$HOME/bin" "$HOME/go/bin" "$HOME/.cargo/bin" "$HOME/.dotnet/tools" "$HOME/.npm-global/bin" "$HOME/.yarn/bin"; do
  [ -d "$p" ] && export PATH="$p:$PATH"
done

# config XDG_DATA_DIRS
export XDG_DATA_DIRS="/usr/local/share:/usr/share:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share"

# set text editor
export EDITOR=nvim
export VISUAL=nvim

# fzf 
source <(fzf --zsh)

# colors configs
export COLORTERM=truecolor
export MICRO_TRUECOLOR=1
if [ -f "$HOME/.config/scripts/global_colors.sh" ]; then
  source "$HOME/.config/scripts/global_colors.sh"
fi

# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY        # store timestamps with each entry
setopt SHARE_HISTORY           # share history between all open sessions
setopt INC_APPEND_HISTORY      # append to history file immediately
setopt HIST_IGNORE_DUPS        # don't record consecutive duplicate commands
setopt HIST_IGNORE_ALL_DUPS    # remove older duplicate entries
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_VERIFY

#compinit
bindkey -e
zstyle :compinstall filename '/home/datavikingr/.zshrc'
autoload -Uz compinit
compinit

source $HOME/powerlevel10k/powerlevel10k.zsh-theme
#eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)";;

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# aliases
source "$HOME/.aliases"
[[ -f "$HOME/.secrets" ]] && source "$HOME/.secrets"
source "$HOME/.music"

# rust
source "$HOME/.cargo/env"

# opencode
export PATH=/home/datavikingr/.opencode/bin:$PATH

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/datavikingr/.lmstudio/bin"
