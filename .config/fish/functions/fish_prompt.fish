function fish_prompt
    if __fish_prompt_cursor_not_at_top
        echo
    end

    set -g fish_prompt_pwd_dir_length 0
    set -l c_frame (set_color cyan)
    set -l c_user (set_color -o blue)
    set -l c_path (set_color 00d787)
    set -l c_sym (set_color -o blue)
    set -l c_reset (set_color normal)

    # Gestione dell'ambiente virtuale Python (fuori dalle parentesi del path)
    set -l env_str ""
    if set -q VIRTUAL_ENV
        set -l env_name (basename "$VIRTUAL_ENV")
        set -l env_color (set_color -o yellow)
        set -l dim_color (set_color cyan)
        set env_str "$dim_color ($env_color$env_name$dim_color)"
    end

    printf '%s┌──(%s%s%s@%s%s%s)-[%s%s%s]%s%s\n' \
        $c_frame \
        $c_user $USER $c_frame $c_user $hostname \
        $c_frame \
        $c_path (prompt_pwd) \
        $c_frame \
        $env_str \
        $c_reset

    printf '%s└─%s$%s ' \
        $c_frame \
        $c_sym \
        $c_reset
end

function __fish_prompt_cursor_not_at_top --description 'Vero se il cursore NON è sulla riga 1 del terminale'
    if not status is-interactive
        return 1
    end

    set -l old_stty (stty -g < /dev/tty 2>/dev/null)
    if test -z "$old_stty"
        return 1
    end

    stty -echo -icanon time 1 min 0 </dev/tty 2>/dev/null

    printf '\e[6n' >/dev/tty
    set -l response (dd bs=1 count=32 2>/dev/null < /dev/tty | string collect)

    stty $old_stty </dev/tty 2>/dev/null

    set -l row (string match -rg '\e\[(\d+);\d+R' -- $response)

    if test -z "$row"
        return 1
    end

    test "$row" -gt 1
end
