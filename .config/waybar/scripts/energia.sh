#!/bin/sh
# Botão da waybar para o power-profiles-daemon (modo de energia).
# Sem argumento: imprime o modo atual em JSON para a waybar. Com "toggle": passa para o próximo modo.
# Ordem do ciclo: economia -> equilibrado -> desempenho -> economia.

atual=$(powerprofilesctl get)

if [ "$1" = "toggle" ]; then
    case "$atual" in
        power-saver) powerprofilesctl set balanced ;;
        balanced)    powerprofilesctl set performance ;;
        *)           powerprofilesctl set power-saver ;;
    esac
    pkill -RTMIN+11 -x waybar   # atualiza o ícone na hora
    exit 0
fi

case "$atual" in
    performance) printf '{"text":"󰓅","class":"performance","tooltip":"Energia: desempenho máximo\\nClique para economia"}\n' ;;
    balanced)    printf '{"text":"󰾅","class":"balanced","tooltip":"Energia: equilibrado\\nClique para desempenho máximo"}\n' ;;
    power-saver) printf '{"text":"󰾆","class":"power-saver","tooltip":"Energia: economia de bateria\\nClique para equilibrado"}\n' ;;
esac
