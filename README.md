# homebrew-heddle

Homebrew-Tap für [heddle](https://github.com/thilob97/heddle) – das
Ticket-System für agentische Arbeit (macOS und Linux, arm64 und amd64).

## Installieren

```sh
brew install thilob97/heddle/heddle
```

Die Formel lädt die Release-Archive direkt von GitHub und prüft ihre
SHA-256-Summe. Sie installiert nach `<prefix>/bin/heddle` (arm64 und intel) und
zeigt im Wächter auf `<prefix>/opt/heddle/bin/heddle`, damit ein Upgrade nicht
ins Leere läuft.

## Wächter

Das Paket legt nur `heddle` ins Homebrew-Präfix. Den Wächter (macOS: launchd,
Linux: systemd-User-Timer) richtet jede Benutzerin selbst ein:

```sh
heddle tick --install
```

## Aktualisieren

```sh
brew upgrade heddle
```

Die Formel zeigt auf `<prefix>/opt/heddle/bin/heddle`, nicht auf den
Cellar-Pfad der Version; ein Upgrade lässt einen vorhandenen Wächter also
nicht ins Leere zeigen.

## Deinstallieren

```sh
heddle tick --uninstall
brew uninstall heddle
brew untap thilob97/heddle
```

Die Daten unter `~/.local/share/heddle` (bzw. `$HEDDLE_HOME`) bleiben
erhalten.

## Nur eine Installationsart

`install.sh`, Homebrew und die deb/rpm-Pakete legen dieselbe Datei `heddle` an
verschiedenen Orten ab. Betreibe immer nur eine davon – sonst greifen PATH und
Wächter auf unterschiedliche Stände zu.
