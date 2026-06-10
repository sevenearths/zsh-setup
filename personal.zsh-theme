#PROMPT='%{$fg_bold[red]%}%m%{$reset_color%}:%{$fg[cyan]%}%c%{$reset_color%}:%# '
PROMPT='%{$fg[cyan]%}%c%{$reset_color%}:%# '
RPROMPT='$(aws_profile_display) %{$fg_bold[green]%}$(git_prompt_info)%{$reset_color%}'

ZSH_THEME_GIT_PROMPT_PREFIX="<%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[green]%} %{$fg[yellow]%}✗%{$fg[green]%}>%{$reset_color%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[green]%}>"

aws_profile_display() {
  if [[ "${AWS_PROFILE:-default}" == "LIVE" ]]; then
    echo "%{\e[5m%}%{$fg_bold[red]%}<!!!LIVE!!!>%{\e[25m%}%{$reset_color%}"
  else
    echo "<%{$fg_bold[green]%}${AWS_PROFILE:-default}%{$reset_color%}>"
  fi
}

