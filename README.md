# Ballsino – Prototyp

Physik-Puzzle für Kinder von 5 bis 9 Jahren. Mit dem Finger wird Knete weggewischt, damit die Kullis (kleine Kugelwesen) zu ihrem hungrigen Freund Mampf rollen.

Dieser Prototyp prüft eine Frage: **Macht das Wegwischen und Rollen Spass?** Grafik, Ton und Menüs sind bewusst einfach gehalten.

## Was drin ist

- Knete zum Wegwischen mit Finger oder Maus, mit weichen Rändern
- Kullis mit echter 2D-Physik (rollen, hüpfen, fallen), Augen schauen zu Mampf
- Mampf öffnet den Mund, wenn ein Kulli in der Nähe ist, und freut sich beim Futtern
- 3 Levels, Knopf «Nochmal», Konfetti und «Super gemacht!» am Ende
- Kein Verlieren: fällt ein Kulli aus dem Feld, kommt er zurück an den Start
- Keine Werbung, keine Datensammlung, kein Internet

## Test-APK aufs Handy

Bei jedem Push auf `main` baut GitHub Actions die APK (`.github/workflows/android.yml`) und veröffentlicht sie als «Ballsino Test»-Version unter **Releases**. `Ballsino.apk` auf dem Handy herunterladen, das Installieren aus dem Browser erlauben und installieren.

Test-APKs sind Debug-Builds, signiert mit dem Debug-Schlüssel in `tools/debug.keystore`. Für den Play Store braucht es später einen eigenen, geheimen Upload-Schlüssel.

## Am Computer ausprobieren

1. [Godot 4.6](https://godotengine.org/download) herunterladen (Standard-Version, nicht .NET) und starten.
2. «Importieren» wählen und die Datei `project.godot` aus diesem Ordner öffnen.
3. Oben rechts auf ▶ (oder F5) klicken. Mit gedrückter Maustaste wischen.

## Auf dem Android-Handy ausprobieren

Am einfachsten über die Ein-Klick-Ausführung von Godot:

1. Auf dem Handy die **Entwickleroptionen** und **USB-Debugging** einschalten (Einstellungen > Über das Telefon > 7-mal auf «Build-Nummer» tippen).
2. In Godot: *Editor > Exportvorlagen verwalten* > «Herunterladen und installieren».
3. *Projekt > Exportieren* > «Hinzufügen» > **Android**. Godot zeigt an, was noch fehlt (Android SDK / Java). Der Anleitung unter [Exporting for Android](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html) folgen.
4. Handy per USB anschliessen. Oben rechts im Godot-Editor erscheint ein Android-Symbol. Darauf klicken, das Spiel startet auf dem Handy.

## Aufbau

| Datei | Inhalt |
| --- | --- |
| `scripts/main.gd` | Levels laden, Wisch-Steuerung, Futtern, Knöpfe |
| `scripts/knete.gd` | Knete als Zellraster, Optik und Kollision |
| `scripts/kulli.gd` | Kugelwesen mit Physik und Gesicht |
| `scripts/mampf.gd` | Der hungrige Freund |
| `scripts/levels.gd` | Level-Daten (Knete, Steine, Startpunkte) |

Neue Levels entstehen, indem man in `scripts/levels.gd` einen weiteren Eintrag ergänzt.
