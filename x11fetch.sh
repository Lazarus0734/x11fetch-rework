#!/usr/bin/env bash

xorg_ver=$(xdpyinfo 2>/dev/null | awk '/X.Org version:/ {print $3}')
[ -z "$xorg_ver" ] && xorg_ver=$(Xorg -version 2>&1 | awk '/X.Org X Server/ {print $4}')
wm_id=$(xprop -root -notype _NET_SUPPORTING_WM_CHECK 2>/dev/null | awk '{print $NF}')
wm=$(xprop -id "$wm_id" -notype _NET_WM_NAME 2>/dev/null | cut -d'"' -f2)
[ -z "$wm" ] && wm="${XDG_CURRENT_DESKTOP:-unknown}"
res=$(xdpyinfo 2>/dev/null | awk '/dimensions:/ {print $2; exit}')
dpi=$(xdpyinfo 2>/dev/null | awk '/resolution:/ {print $2; exit}')
monitors=$(xrandr --listmonitors 2>/dev/null | awk 'NR>1 {print $4}' | paste -sd ", " -)
ext_count=$(xdpyinfo 2>/dev/null | awk '/number of extensions:/ {print $4}')
c1='\033[1;33m'
c2='\033[1;37m'
r='\033[0m'

logo=(
  "   @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@   "
  "  @@@@@...::-@@@@@@@@@@@@@@@..@@@@@  "
  " @@@@@@@...:::@@@@@@@@@@@@%.:@@@@@@@ "
  "@@@@@@@@@:..:::-@@@@@@@@@:.@@@@@@@@@@"
  "@@@@@@@@@@%....::*@@@@@@..#@@@@@@@@@@"
  "@@@@@@@+=+@@......@@@@:.%@@@@#@@@@@@@"
  "@@@@@==+@@@@@.   ...@..@@@@@@@@#@@@@@"
  "@@@@===@@@@@@@#    = .@@@@@@@@@@%@@@@"
  "@@@===+@@@@@@@@. =    @@@@@@@@@@@#@@@"
  "@@@===+@@@@@@@  @.     .@@@@@@@@@#@@@"
  "@@@+===@@@@@% .@@@@      @@@@@@@#%@@@"
  " @@@+===@@@. @@@@@@@      @@@@@##@@@ "
  "  @@@@+=++-.@@@@@@@@@:     .@##@@@@  "
  "   @@@@@:++++*#@@%@@@@@  *##-@@@@@   "
)

info=(
  "${c2}Display:${r}    ${DISPLAY:-:0}"
  "${c2}X.Org:${r}      ${xorg_ver:-unknown}"
  "${c2}WM / DE:${r}    ${wm}"
  "${c2}Resolution:${r} ${res:-unknown} (${dpi:-unknown} DPI)"
  "${c2}Monitors:${r}   ${monitors:-unknown}"
  "${c2}Extensions:${r} ${ext_count:-0}"
)

printf "\n"
total=${#logo[@]}
for ((i = 0; i < total; i++)); do
  printf "  ${c1}%b${r}" "${logo[$i]}"
  if [ "$i" -lt "${#info[@]}" ]; then
    printf "   %b\n" "${info[$i]}"
  else
    printf "\n"
  fi
done
printf "\n"
