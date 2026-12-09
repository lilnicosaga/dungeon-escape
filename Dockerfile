FROM eclipse-temurin:21-jre-jammy

RUN apt-get update && apt-get install -y --no-install-recommends \
      xvfb x11vnc novnc websockify fonts-dejavu-core libxtst6 libxrender1 libxi6 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY DungeonEscape.jar /app/DungeonEscape.jar
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh \
 && printf '<meta http-equiv="refresh" content="0; url=vnc.html?autoconnect=true&resize=scale&reconnect=true">' \
    > /usr/share/novnc/index.html

ENV DISPLAY=:0 SCREEN=1280x800x24
CMD ["/app/start.sh"]
