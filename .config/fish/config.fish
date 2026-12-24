# Disattiva il prompt nativo dell'ambiente virtuale Python
set -g PYENV_VIRTUALENV_DISABLE_PROMPT 1

# Esegue il source del prompt custom a ogni avvio del terminale
source ~/.config/fish/functions/fish_prompt.fish 2>/dev/null

function act_pyenv
    source ~/.pyenv/versions/$argv[1]/envs/$argv[2]/bin/activate.fish
end

starship init fish | source
set -gx EZA_COLORS "reset:ex=1;38;5;255:di=1;38;5;251:fi=38;5;247:ln=38;5;243:su=38;5;239:sg=38;5;239:pi=38;5;236:so=38;5;236:bd=38;5;236:cd=38;5;236:tw=38;5;234:ow=38;5;234:st=38;5;234:or=38;5;232:mi=38;5;232"
thefuck --alias | source
