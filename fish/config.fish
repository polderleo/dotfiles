set fish_greeting
set sponge_purge_only_on_exit true

# Set PATH and environment
# If TERM_PROGRAM is not tmux, since tmux will already have sourced the environment
if test -z "$TMUX" -a "$TERM_PROGRAM" != tmux
    source ~/dotfiles/fish/env.fish
end

# Set functions directory to dotfiles
set -U fish_function_path ~/dotfiles/fish/functions $fish_function_path
set -U fish_functions_dir ~/dotfiles/fish/functions

# Helper function to save functions to dotfiles
function dotsave --description 'Save current function to dotfiles'
    # string match -r emits full match then capture groups — use [2] for (\w+), not the whole list
    set -l m (string match -r 'function\s+(\w+)' $history[1])
    set -l funcname $m[2]
    if test -n "$funcname"
        funcsave -d ~/dotfiles/fish/functions -- $funcname
        echo "Function '$funcname' saved to dotfiles"
    else
        echo "Could not determine function name from history"
    end
end

# Init Atuin. Override fzf.fish's Ctrl-R history binding with Atuin.
ATUIN_NOBIND=true atuin init fish | source
bind \cr _atuin_search
bind -M insert \cr _atuin_search
# Keep Fish's default prefix-based history navigation on Up.
bind up up-or-search
bind -M insert up up-or-search
# Restore Ctrl-A's conventional beginning-of-line behavior.
bind \ca beginning-of-line
bind -M insert \ca beginning-of-line

# Atuin AI: type ? at an empty prompt to describe the command you want.
atuin ai init fish | source

# Config any-nix-shell
any-nix-shell fish | source

# fnm
fnm env --use-on-cd --shell fish | source

function ya
    set tmp (mktemp -t "yazi-cwd.XXXXX")
    yazi $argv --cwd-file="$tmp"
    if set cwd (cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
        builtin cd -- "$cwd"
    end
    rm -f -- "$tmp"
end

# Homebrew completions (after PATH is set in env.fish)
if test -d /opt/homebrew/share/fish/completions
    set -p fish_complete_path /opt/homebrew/share/fish/completions
else if test -d /usr/local/share/fish/completions
    set -p fish_complete_path /usr/local/share/fish/completions
end

if test -d /opt/homebrew/share/fish/vendor_completions.d
    set -p fish_complete_path /opt/homebrew/share/fish/vendor_completions.d
else if test -d /usr/local/share/fish/vendor_completions.d
    set -p fish_complete_path /usr/local/share/fish/vendor_completions.d
end

# Temporarily disabled due to micromamba build failure
# eval "$(micromamba shell hook --shell fish)"
