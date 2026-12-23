# Mehrspieler-Server für "Uisge – Highland Distillers" (Godot 4.8 headless, ohne Optik)
# render.com: Web Service mit Docker; der Port kommt aus der Umgebungsvariable PORT.
FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates wget unzip libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

ARG GODOT_VERSION=4.8-stable
RUN wget -q "https://github.com/godotengine/godot-builds/releases/download/${GODOT_VERSION}/Godot_v${GODOT_VERSION}_linux.x86_64.zip" -O /tmp/godot.zip \
    && unzip -q /tmp/godot.zip -d /opt \
    && mv "/opt/Godot_v${GODOT_VERSION}_linux.x86_64" /opt/godot \
    && chmod +x /opt/godot \
    && rm /tmp/godot.zip

WORKDIR /srv
COPY uisge.pck .

ENV PORT=8070
EXPOSE 8070

# Partie mit zwei menschlichen Brennereien (freie Plätze bleiben ohne Spieler), KI-Mitbewerber wie im Solo
CMD ["sh", "-c", "exec /opt/godot --headless --main-pack /srv/uisge.pck -- --server --players=2 --novisual"]
