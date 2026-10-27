############################################################
# Simple but Cute and Helpful (TM) Shell Settings — macOS / zsh
#
# cat feedback >> "bapijun@gmail.com"
############################################################

# If not running interactively, don't do anything
[[ -o interactive ]] || return

# Distribute zshrc into smaller, more specific files
source ~/.zshrc.d/defaults
source ~/.zshrc.d/functions
source ~/.zshrc.d/exports
source ~/.zshrc.d/git      # Conveniences - Display current branch etc
source ~/.zshrc.d/alias    # Alias - your define
source ~/.zshrc.d/prompt   # Fancy prompt with time and current working dir

# Add z.sh for automatic jump
# Maintains a jump-list of the directories you actually use
# https://github.com/rupa/z/blob/master/z.sh
. ~/.zshrc.d/z.sh
