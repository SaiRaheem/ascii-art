#!/usr/bin/env bash
# simple animated "Happy Birthday, NAME!" with balloons/confetti
NAME="${1:-NAME}"   # pass name as first arg, or edit here
tput civis              # hide cursor
trap "tput cnorm; exit" INT TERM EXIT

frames=(
"\
\033[1;33m     .-''''-.\033[0m
\033[1;31m    /  .--.  \ \033[0m
\033[1;32m   /  /    \  \ \033[0m
\033[1;34m  |  |  HB  |  |\033[0m
\033[1;35m   \  \    /  / \033[0m
\033[1;36m    \  '--'  /  \033[0m
\033[1;37m     `-.__.-'   \033[0m

\033[1;93m   H A P P Y   B I R T H D A Y\033[0m
\033[1;96m          ${NAME}!\033[0m
"
"\
\033[1;31m      (\033[1;33m*\033[1;31m)\033[0m    \033[1;35m(\033[1;32m*\033[1;35m)\033[0m
\033[1;32m       )   (\033[0m     \033[1;34m )   (\033[0m
\033[1;93m   H A P P Y   B I R T H D A Y\033[0m
\033[1;96m         ${Raheem}! \033[0m
"
"\
\033[1;36m    .-''''-.\033[0m   \033[1;31m  .-''''-.\033[0m
\033[1;35m   /  .--.  \ \033[0m  \033[1;32m /  .--.  \ \033[0m
\033[1;33m  /  /    \  \ \033[0m \033[1;34m/  /    \  \ \033[0m
\033[1;92m |  |  HB  |  |\033[0m \033[1;95m|  |  HB  |  |\033[0m
\033[1;31m  \  \    /  / \033[0m  \033[1;36m \  \    /  / \033[0m
\033[1;97m   `-.__.-'   \033[0m   \033[1;93m `-.__.-'   \033[0m

\033[1;93m   H A P P Y   B I R T H D A Y\033[0m
\033[1;96m         ${NAME}! \033[0m
"
)

while true; do
  for f in "${frames[@]}"; do
    printf "\033[2J\033[H"        # clear screen
    printf "%b\n" "$f"
    sleep 0.5
  done
done
