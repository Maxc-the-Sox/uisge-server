# Uisge – Highland Distillers: Mehrspieler-Server

Prototyp des Mehrspieler-Servers. Das Repo enthält nur das `Dockerfile` und die Spieldaten `uisge.pck`
(dieselben wie in der Browser-Version); der Quellcode liegt im privaten Spiel-Repo.

- Der Server läuft als Godot 4.8 headless ohne Optik, rechnet die Partie und spricht WebSocket auf dem Port aus `PORT`.
- Clients verbinden sich mit `wss://<dienst>.onrender.com` (Desktop: `--connect=…`).
- Aktualisiert wird mit `tools/publish_server.ps1` im Spiel-Repo, danach Push über GitHub Desktop; render.com baut neu.
- Der kostenlose Dienst schläft nach einigen Minuten ohne Verbindung ein; der erste Aufruf weckt ihn (etwa eine Minute).
  Er hat keine dauerhafte Festplatte – gespeichert wird bei den Spielern.
