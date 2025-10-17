HISTFILE=~/.config/zsh/.histfile
HISTSIZE=5000
SAVEHIST=100000
setopt autocd extendedglob
unsetopt beep
bindkey -v

# Enable syntax highlighting and autosuggestions
source ~/.config/zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.config/zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
# Prompt customization
# PROMPT='%F{magenta}❯_✦%f %F{white}%n%f %F{magenta}❯%f '
# RPROMPT='%F{blue}✦%f%B%F{blue}%1~%f%b '

# Git branch function for RPROMPT
#git_branch() {
#  local branch
#  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
#  if [ -n "$branch" ]; then
#    echo " $branch"  # Use a Git icon or "on branch_name"
#  fi
#}

# copied from bashrc
eval "$(zoxide init zsh)"

# starship

eval "$(starship init zsh)"

# copied alias




#alias cp="cp -i"                          # confirm before overwriting something
#alias df='df -h'                          # human-readable sizes
#alias free='free -m'                      # show sizes in MB
#alias np='nano -w PKGBUILD'
#alias more=less

xhost +local:root > /dev/null 2>&1


# Set the default editor
export EDITOR=nvim
export VISUAL=nvim
alias pico='edit'
alias spico='sedit'
alias nano='edit'
alias snano='sedit'
alias vim='nvim'

# Edit this .bashrc file
alias ebrc='vi ~/dotfiles/bash/.bashrc'
alias ezsh= 'nvim ~/dotfiles/zsh/.config/zsh/.zshrc'
# Alias's to modified commands
alias cp='cp -i'
alias mv='mv -i'
alias rm='trash -v'
alias mkdir='mkdir -p'
alias ps='ps auxf'
alias ping='ping -c 10'
alias less='less -R'
alias cls='clear'
alias apt-get='sudo apt-get'
alias multitail='multitail --no-repeat -c'
alias freshclam='sudo freshclam'
alias vi='nvim'
alias svi='sudo vi'
alias vis='nvim "+set si"'
alias ktock='tock -c -m -s -C 9'
alias :q='exit'
alias :c='clear'
alias :rc='vi ~/.bashrc'
alias yeet='rm -rf'
alias pacsyu='sudo pacman -Syu'
alias pacr='sudo pacman -R'
alias pacrns='sudo pacman -Rns'
alias pacs='sudo pacman -S'
alias parus='paru -S'
alias parur='paru -R'
alias yays='yay -S'
alias yayr='yay -R'
alias clone='git clone'
alias newd='mkdir'
alias sl='exa -a --icons'

# Change directory aliases
alias home='cd ~'
alias cd..='cd ..'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Alias's for multiple directory listing commands
alias la='ls -Alh'                # show hidden files
alias ls='ls -aFh --color=always' # add colors and file type extensions
alias lx='ls -lXBh'               # sort by extension
alias lk='ls -lSrh'               # sort by size
alias lc='ls -lcrh'               # sort by change time
alias lu='ls -lurh'               # sort by access time
alias lr='ls -lRh'                # recursive ls
alias lt='ls -ltrh'               # sort by date
alias lm='ls -alh |more'          # pipe through 'more'
alias lw='ls -xAh'                # wide listing format
alias ll='ls -Fls'                # long listing format
alias labc='ls -lap'              #alphabetical sort
alias lf="ls -l | egrep -v '^d'"  # files only
alias ldir="ls -l | egrep '^d'"   # directories only

# Alias's for safe and forced reboots
alias rebootsafe='sudo shutdown -r now'
alias rebootforce='sudo shutdown -r -n now'

# KITTY - alias to be able to use kitty features when connecting to remote servers(e.g use tmux on remote server)

alias kssh="kitty +kitten ssh"

alias cat='bat'

#kwifi
alias kwifi='~/kscript/wifi.sh'

#liutil
alias ktitus='curl -fsSL christitus.com/linux | sh'

# bruh noob

#alias kleaf='clear && fastfetch'

alias klear='clear && if [ "$SHELL" = "$(which zsh)" ]; then exec zsh; else exec bash; fi'

alias klea='clear && zsh'

alias kcat='clear && bash -c "~/kscript/kittycat.sh | lolcat"'

alias kyt='mpv --ytdl-format="bestvideo[height<=720]+bestaudio/best"'

alias shizuku='adb shell sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh'

alias ksend='adb push'

alias kovi='nvim $(fzf -m --preview="bat --color=always {}")'

alias kanime='fastanime -p animepahe -q 720 -A --fzf --preview --icons anilist'

alias kmanga='/media/Linux/Media/Download/firefox/manga.AppImage'

alias kretitle='~/kscript/retitle.sh'

alias krcswitch='
if [ "$SHELL" = "$(which zsh)" ]; then
    echo "Switching default shell to Bash..."
    chsh -s $(which bash)
    echo "Default shell changed to Bash. Please log out and log back in."
elif [ "$SHELL" = "$(which bash)" ]; then
    echo "Switching default shell to Zsh..."
    chsh -s $(which zsh)
    echo "Default shell changed to Zsh. Please log out and log back in."
else
    echo "Unknown shell. Current shell: $SHELL"
fi
'

alias kboot='~/kscript/bootop.groovy'
alias meow='~/kscript/meow.zsh && exit'

# brightness control

alias kbright='~/kscript/kbright.zsh'

# sddm animated theme

alias ksddmtheme='sh -c "$(curl -fsSL https://raw.githubusercontent.com/keyitdev/sddm-astronaut-theme/master/setup.sh)"' 

#source pip
#
alias kpip='source ~/.venv/bin/activate'

fastfetch

export PATH="$HOME/.cargo/bin:$PATH"

# Custom Aliases
alias ll="ls -lah --color=auto"
alias cls="clear"
alias gs="git status"

# git auto update dotfiles- push

alias kupdatedot='~/kscript/updatedotfiles.sh'

# Command history settings
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
setopt sharehistory

# Enable auto-correction
setopt correct

# Disable Close prevention
setopt no_check_jobs

# Enable plugins
autoload -U compinit && compinit

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
