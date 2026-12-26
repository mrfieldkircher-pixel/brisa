#!/bin/bash
set -euo pipefail
umask 077
: "${BRISA_PASSWORD:?Defina BRISA_PASSWORD no Render}"
if (( ${#BRISA_PASSWORD} < 16 || ${#BRISA_PASSWORD} > 64 )) || [[ $BRISA_PASSWORD == *$'\n'* ]]; then
 echo 'Use uma senha de 16 a 64 caracteres em uma linha.' >&2; exit 1
fi
port=${PORT:-10000}
[[ $port =~ ^[0-9]{4,5}$ ]] || exit 1
export DISPLAY=:42 LANG=C.UTF-8
mkdir -p /tmp/brisa ~/.fluxbox ~/Documentos
printf '%s\n' "$BRISA_PASSWORD" | htpasswd -niB -C 6 brisa > /tmp/brisa/users
unset BRISA_PASSWORD
sed "s/@PORT@/$port/g" /opt/brisa/nginx.conf >/tmp/brisa/nginx.conf
cp /opt/brisa/menu ~/.fluxbox/menu
mkdir -p ~/.local/bin
printf "%s\n" "#!/bin/sh" "exec fbsetroot -solid \"#114453\"" > ~/.local/bin/fbsetbg
chmod 700 ~/.local/bin/fbsetbg
export PATH="$HOME/.local/bin:$PATH"
echo 'session.menuFile: /home/brisa/.fluxbox/menu' > ~/.fluxbox/init
Xvfb :42 -screen 0 1152x720x24 -nolisten tcp -noreset &
for i in {1..60}; do xdpyinfo >/dev/null 2>&1 && break; sleep .1; done
xdpyinfo >/dev/null
dbus-run-session -- bash -c '
 fluxbox > /tmp/brisa/flux.log 2>&1 &
 wm=$!
 sleep 1
 fbsetroot -solid "#114453"
 xterm -title "Brisa Linux" -geometry 78x22+110+92 -fa Monospace -fs 12 -bg "#102031" -fg "#d9fff2" -e bash -c "cat /opt/brisa/ajuda.txt; exec bash -i" &
 wait "$wm"
' &
x11vnc -localhost -no6 -display :42 -rfbport 5900 -forever -shared -nopw -quiet -noxdamage -wait 40 &
websockify 127.0.0.1:6080 127.0.0.1:5900 &
nginx -c /tmp/brisa/nginx.conf -g 'daemon off;' &
wait -n
exit 1
