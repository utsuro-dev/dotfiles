function checkup
    set green "\e[32m"
    set cyan "\e[36m"
    set yellow "\e[33m"
    set end "\e[0m"
    set LOG_FILE "/var/log/pacman.log"

    if not test -r $LOG_FILE
        printf "\e[31m[ERRORE] Non hai i permessi per leggere %s. Riprova con sudo.\e[0m\n" $LOG_FILE
        return 1
        fi

        echo

        printf "$green=== ULTIMI AGGIORNAMENTI COMPLETI DI SISTEMA (Pacman -Syu) ===$end\n"
        grep "starting full system upgrade" $LOG_FILE | tail -n 3
        echo

        printf "$cyan=== ULTIMI UPDATE COMPLETI / AUR GESTITI DA YAY ===$end\n"
        grep -E "upgraded|installed" $LOG_FILE | grep -v -E "core/|extra/|multilib/" | grep -i yay | tail -n 3
        if not grep -E "upgraded|installed" $LOG_FILE | grep -v -E "core/|extra/|multilib/" | grep -i yay >/dev/null
            grep -E "upgraded|installed" $LOG_FILE | grep -v -E "core/|extra/|multilib/" | tail -n 3
            fi
            echo

            printf "$yellow=== ULTIMI UPDATE COMPLETI / AUR GESTITI DA PARU ===$end\n"
            grep -E "upgraded|installed" $LOG_FILE | grep -v -E "core/|extra/|multilib/" | grep -i paru | tail -n 3
            echo
        end
    end
end
