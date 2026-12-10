# Clear screen
clear

# Aliases
alias fzf="fzf --no-separator --no-color --border=none"
alias ff="clear && fastfetch --pipe --logo small"
alias bat="bat -p --theme=base16"
alias ls="eza --color=always"
alias rg="rg --color=always"
alias fd="fd --color=always"
alias rs="source ~/.zshrc"
alias cc="clang"
alias cl="clear"
alias nv="nvim"

# Prompt
export PROMPT="%1~ %# "

# Text editor
export EDITOR="nvim"
export VISUAL="nvim"

# Pager
export MANPAGER="less"
export PAGER="less"
