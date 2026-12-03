# zenbones (dark) colors, low contrast. Hex colors need truecolor or
# `zmodload zsh/nearcolor` (loaded in ~/.zshrc).
_prompt_main='%F{#979fa4}%3~ $(hg_prompt_info)$(git_prompt_info)%f
%(?:%F{#819b69}%1{❯%}%f :%F{#de6e7c}%1{❯%}%f )'

[ -n "$SSH_TTY" ] && PROMPT='%F{#b77e64}%m%f '"$_prompt_main"
[ -z "$SSH_TTY" ] && PROMPT="$_prompt_main"

#RPS1='%(?..%F{red}%? ↵%f)'

ZSH_THEME_GIT_PROMPT_PREFIX="%F{#6e6763}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"

ZSH_THEME_HG_PROMPT_PREFIX="%F{#6e6763}hg:‹%F{#a1938c}"
ZSH_THEME_HG_PROMPT_SUFFIX="%F{#6e6763}› %f"
#ZSH_THEME_HG_PROMPT_DIRTY=" %{$fg[red]%}✗"
ZSH_THEME_HG_PROMPT_CLEAN=""
