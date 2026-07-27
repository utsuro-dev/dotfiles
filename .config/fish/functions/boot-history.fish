function boot-history --argument-names day
    if test -z "$day"
        set_color red
        echo "Errore: Specifica una data nel formato AAAA-MM-GG o usa 'today'"
        set_color normal
        return 1
    end

    set -l target_day "$day"
    if test "$day" = today
        set target_day (date "+%Y-%m-%d")
    end

    # Estrazione dati dai log di sistema
    set -l boots (journalctl --since "$target_day 00:00:00" --until "$target_day 23:59:59" _PID=1 | grep -E "Starting Journal Service|Starting Load/Save OS Random Seed" | string match -r '\b\d{2}:\d{2}:\d{2}\b')
    set -l sleeps (journalctl --since "$target_day 00:00:00" --until "$target_day 23:59:59" _PID=1 | grep -E "Starting System Suspend..." | string match -r '\b\d{2}:\d{2}:\d{2}\b')
    set -l shuts (journalctl --since "$target_day 00:00:00" --until "$target_day 23:59:59" | grep -E "Kernel logging turned off|System is powering down" | string match -r '\b\d{2}:\d{2}:\d{2}\b' | sort -u)

    # Rendering delle linee in colore neutro (grigio scuro)
    echo " "
    set_color 555555
    echo "┌─────────────────────────────────────────┐"
    printf "│ "
    set_color 5f87ff --bold
    printf "%-39s" "SYSTEM LOGS - $target_day"
    set_color 555555
    echo " │"
    echo "├─────────────────────────────────────────┤"
    printf "│ "
    set_color normal
    printf "%-14s" EVENTO
    set_color 555555
    printf " │ "
    set_color normal
    printf "%-22s" "TIMESTAMP / ORARIO"
    set_color 555555
    echo " │"
    echo "├────────────────┬────────────────────────┤"

    # Sezione Avvio (Scritta Verde Neon)
    if test -n "$boots"
        for b in $boots
            set_color 555555
            printf "│ "
            set_color 00ffaf --bold
            printf "%-14s" Avvio
            set_color 555555
            printf " │ "
            set_color normal
            printf "%-22s" "$b"
            set_color 555555
            echo " │"
        end
    else
        set_color 555555
        printf "│ "
        set_color normal
        printf "%-14s" Avvio
        set_color 555555
        printf " │ "
        set_color 555555
        printf "%-22s" "--:--:--"
        set_color 555555
        echo " │"
    end

    # Sezione Sospensione (Scritta Arancione Vivace)
    if test -n "$sleeps"
        for s in $sleeps
            set_color 555555
            printf "│ "
            set_color ffaf00 --bold
            printf "%-14s" Sospensione
            set_color 555555
            printf " │ "
            set_color normal
            printf "%-22s" "$s"
            set_color 555555
            echo " │"
        end
    else
        set_color 555555
        printf "│ "
        set_color normal
        printf "%-14s" Sospensione
        set_color 555555
        printf " │ "
        set_color 555555
        printf "%-22s" "--:--:--"
        set_color 555555
        echo " │"
    end

    # Sezione Spegnimento (Scritta Rosso Fuoco)
    if test -n "$shuts"
        for sh in $shuts
            set_color 555555
            printf "│ "
            set_color ff5f5f --bold
            printf "%-14s" Spegnimento
            set_color 555555
            printf " │ "
            set_color normal
            printf "%-22s" "$sh"
            set_color 555555
            echo " │"
        end
    else
        set_color 555555
        printf "│ "
        set_color normal
        printf "%-14s" Spegnimento
        set_color 555555
        printf " │ "
        set_color 555555
        printf "%-22s" "--:--:--"
        set_color 555555
        echo " │"
    end

    set_color 555555
    echo "└────────────────┴────────────────────────┘"
    set_color normal
    echo " "
end
