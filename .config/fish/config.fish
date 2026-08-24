# Disattiva il prompt nativo dell'ambiente virtuale Python
set -g PYENV_VIRTUALENV_DISABLE_PROMPT 1

# Esegue il source del prompt custom a ogni avvio del terminale
source ~/.config/fish/functions/fish_prompt.fish 2>/dev/null

function act_pyenv
    source ~/.pyenv/versions/$argv[1]/envs/$argv[2]/bin/activate.fish
end
