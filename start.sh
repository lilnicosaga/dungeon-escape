#!/bin/bash
# Virtual screen -> VNC -> noVNC web page on $PORT (Render sets PORT)
PORT="${PORT:-10000}"
Xvfb :0 -screen 0 "$SCREEN" &
sleep 1
x11vnc -display :0 -forever -shared -nopw -rfbport 5900 -quiet &
websockify --web /usr/share/novnc "$PORT" localhost:5900 &
# Relaunch the game whenever it is closed so the link always shows a game
while true; do
  java -jar /app/DungeonEscape.jar
  sleep 1
done
