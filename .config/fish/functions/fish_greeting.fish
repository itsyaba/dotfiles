function fish_greeting
    # Ax-Shell style fetch. Old Caelestia greeting: fish_greeting_caelestia
    command -v fastfetch &> /dev/null; or return
    set -l cfg ~/.config/fastfetch/ax.jsonc
    if set -q KITTY_WINDOW_ID
        # kitty: kitty graphics (tmux passthrough is on in tmux.conf)
        if set -q TMUX
            fastfetch -c $cfg --logo-type kitty
        else
            fastfetch -c $cfg --logo-type kitty-direct
        end
    else if string match -q 'foot*' -- $TERM; or set -q TMUX
        fastfetch -c $cfg --logo-type sixel
    else
        fastfetch -c $cfg --logo-type none
    end
end
