function rice --description 'Ax-Shell style tmux layout: shell + katakana rain + pipes'
    if not command -q tmux
        echo "tmux is not installed: yay -S tmux unimatrix-git pipes-rs-bin"; return 1
    end
    set -l s $USER
    if tmux has-session -t $s 2>/dev/null
        test -n "$TMUX"; and tmux switch-client -t $s; or tmux attach -t $s
        return
    end
    tmux new-session -d -s $s -x (tput cols) -y (tput lines)
    if command -q unimatrix
        tmux split-window -h -l 24% -t $s "unimatrix -s 93 -c yellow -l k -n -f -o"
    end
    if command -q pipes-rs
        tmux split-window -v -l 55% -t $s "pipes-rs -c ansi -p 1 -r 0.5 -k heavy,curved"
    end
    tmux select-pane -t $s:0.0
    test -n "$TMUX"; and tmux switch-client -t $s; or tmux attach -t $s
end
