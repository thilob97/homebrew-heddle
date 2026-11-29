# homebrew-heddle

Homebrew-Tap für [heddle](https://github.com/thilob97/heddle) – das
Ticket-System für agentische Arbeit (macOS und Linux, arm64 und amd64).

Das Repository ist privat; auch die Release-Assets liegen hinter GitHub. Der
Tap und die Formel brauchen deshalb ein Token mit Lesezugriff auf
`thilob97/heddle`:

```sh
gh auth login                      # einmalig
gh auth setup-git                  # git-Zugang für den Tap-Klon
export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)
```

## Installieren

```sh
brew tap thilob97/heddle
brew trust thilob97/heddle     # Homebrew 7: fremden Tap einmal freigeben
brew install heddle
```

Das Token muss in jeder Shell gesetzt sein, in der `brew install`,
`brew upgrade` oder `brew fetch` läuft: die Formel lädt die Assets über die
GitHub-API (`Accept: application/octet-stream`) und prüft die SHA-256-Summe aus
dem Release.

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
