# Webprofil – geprüfter Kursstand

Stand 26.11.2026, Kursversion 0.1.0-preview.6. Stabile, etablierte Produktlinien mit aktuellen Korrekturen; kein automatisches latest-Upgrade.

| Bestandteil | Geprüfte Version |
| --- | --- |
| Node.js / npm | 24.22.3 / 11.19.1 |
| Next.js | 16.4.6 |
| React / React DOM | 19.3.1 |
| TypeScript | 6.0.3 |
| @types/node | 24.19.4 |
| @types/react / @types/react-dom | 19.3.3 / 19.3.0 |
| @playwright/test | 1.65.1 |

Node24 ist die etablierte LTS-Linie; die Profilanforderung bleibt in dieser Hauptversion. Next16.4.6 enthält die November-Sicherheitskorrekturen. TypeScript6 ist eine bewusste konservative Kurswahl mit bisheriger Compiler-API/Plugin-Anbindung und eingeschränkter weiterer Patchpflege. TypeScript7 ist ebenfalls stabil, hier aber nicht getestet. Kein allgemeines Herstellerurteil zugunsten älterer Versionen.

Quellen: [Node24](https://nodejs.org/en/download/archive/v24.22.3), [Next-Sicherheit](https://nextjs.org/blog/november-2026-security-release), [Next-TypeScript](https://nextjs.org/docs/app/api-reference/config/typescript), [TypeScript6](https://devblogs.microsoft.com/typescript/announcing-typescript-6-0/), [TypeScript7](https://devblogs.microsoft.com/typescript/announcing-typescript-7-0/). Paketdatei und Lockfile enthalten die genaue Auflösung. Vor einer neuen Einrichtung Support-/Sicherheitshinweise und zusätzliche Bibliotheken prüfen, Abweichungen in der Systemarchitektur begründen. Bestehende Anwendungen nur auf Auftrag gezielt migrieren.

Geprüft unter Windows x64/Chrome: echter Kurs-Bootstrap mit synthetischen Grundlagen, frisches Lockfile und npm ci, Typecheck, Produktionsbuild/-start, Health und GET-API mit Fehlerfall, tatsächliche Frontendinteraktion mit Backendantwort sowie vorhandener Playwright-Kurstest gegen den Entwicklungsserver. Profil-tsconfig unverändert. npm audit meldete am Prüfdatum keine bekannten Befunde; kein umfassender Sicherheitsnachweis. Kosmetisch: favicon.ico fehlt. macOS und andere Browser nicht geprüft.

Das Profil enthält den neutralen Webkern, keine Fachmasken, Beispielrollen oder Tabellen. Optionales Prisma/SQLite, Better Auth, Upload oder KI gehören nicht zum getesteten Baukasten. Nur bei tatsächlichem Bedarf ergänzen und zusammen prüfen. Mocks dürfen nach bestätigter Planung als Gesamtumfang gebaut und gezielt nachgebessert werden.


## Übergabe an den gemeinsamen Vorführstarter

Ergänzung 01.12.2026, preview.11; der oben geprüfte Paketstack bleibt unverändert. Das System dokumentiert tatsächlichen Node-/npm-Pfad und Version, Arbeitsordner, Build-/Startbefehl, Loopback-Bindung, Port, Health/Systemidentität, benötigte Konfiguration und Datenmodi. Keine Annahme, das Terminal stehe bereits im Repository oder verwende die richtige Node-Version.

Für den gemeinsamen Vorführverbund verwendet der E2E-Agent diese Angaben in einer ausführbaren Starter-Datei mit einem Startaufruf, Bereitschaftsprüfung, gesammelten URLs und eigenem Stoppweg gemäss [Multi-Repo-Anleitung](https://github.com/scepbjoern/cas-prdig-starter-kit-e2e/blob/main/docs/MULTI-REPO.md). Pfade vom Skript-/Modulspeicherort ableiten; Einstieg in der vorgesehenen Benutzer-Shell aus anderem Arbeitsverzeichnis testen. Frische synthetische Daten von Wiederaufnahme unterscheiden. Bei Fehlern abbrechen, vorhandene Daten und fremde Prozesse erhalten. Für eine reine Webanwendung sind weder Camunda-/Java-Einrichtung noch deren Firewallprüfung nötig; der lokale Vorführverbund läuft über Loopback ohne eingehende Freigabe.

Die E2E-Übergabe umfasst passende Einstiege für Windows **und macOS**, gegebenenfalls mit gemeinsamem technischen Kern. Vorhandene native Helfer, Pfade und Laufzeiten je Plattform berücksichtigen; Windows-PowerShell-/Firewallbefehle nicht auf macOS übertragen. Startaufruf, URL-Anzeige und Stoppweg je Plattform bereitstellen; bei fehlender Testumgebung die ausstehende Plattformprüfung ausdrücklich nennen.
