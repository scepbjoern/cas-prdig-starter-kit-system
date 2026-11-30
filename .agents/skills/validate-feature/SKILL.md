---
name: validate-feature
description: "Prüft als Implementierungsagent die im Feature Plan vereinbarten Checks, korrigiert Befunde und belegt Abnahmebereitschaft."
---

# validate-feature


Bleibe im Kontext des Implementierers B. Lies vereinbarte Kriterien, Szenarien, Daten und Checks. Führe die relevanten technischen Tests, GUI-/API- und Vertragsprüfungen tatsächlich aus; Playwright und Computer Use passend kombinieren.
Vergleiche erwartetes mit beobachtetem Verhalten. Unpassende Tests nicht einfach als fachlichen Erfolg werten. Bei unklarer Relevanz oder fehlenden Erwartungen fachlich nachfragen, sonst Fehler beheben und betroffene Tests erneut ausführen.
Schreibe knappe Nachweise mit Commit, Umgebung, Testdaten und Ergebnissen nach TEST-EVIDENCE.md. Nicht verfügbare Prüfmittel und nicht ausgeführte Tests ausdrücklich nennen.
Bereite die persönliche Abnahme vor, ohne sie selbst zu erteilen. Es ist kein zusätzlicher unabhängiger Validator erforderlich.

Beauftragte eigene Ergebnisänderungen gemäss den gemeinsamen Sicherungsregeln und Skill commit passend prüfen, gezielt committen und auf den vorgesehenen GitHub-Branch pushen; Remote-Stand prüfen. Offene fachliche Klärung und rein lesende Arbeit erzeugen keinen automatischen Speicherauftrag.

## Moodle-Übergabe

Nutze die Abschlussregel und die direkten Links aus der Kapitelzuordnung in docs/course/PIV-WORKFLOW.md. Als Teil der Implementierung kein zusätzlicher Navigationsblock, wenn implement-feature den Abschluss übernimmt. Bei eigenständiger Übergabe Kapitel 7.3 zur persönlichen Prüfung nennen; tatsächliche lokale Abnahme und ausstehenden Verbundnachweis unterscheiden.

## Wiederanlauf und Design passend zum Änderungsumfang

Beim ersten nutzbaren Stand sowie nach Änderungen an Laufzeit, Start, Konfiguration oder Dateninitialisierung den dokumentierten Start aus einem neuen Benutzerterminal, kontrolliertes Stoppen und erneuten Start mit bestehendem Datenbestand tatsächlich prüfen. Laufzeitunterschiede und bereits laufende eigene Prozesse berücksichtigen; fremde Prozesse und Daten schützen. Keine vollständige Wiederholung bei unveränderten Startbedingungen nach jeder Kleinänderung.

Bei GUI die tatsächlich dargestellten betroffenen Ansichten gegen Design Brief und vorhandene visuelle Referenzen prüfen, nicht nur Klickabläufe. Eigene Testprozesse kontrolliert beenden oder den bewusst laufenden Zustand samt Stoppweg übergeben. Prüfnachweis nennt Umfang, tatsächliche Umgebung und Grenzen.

Für Nebenressourcen, Systemänderungen und Bereinigung docs/course/LOCAL-RESOURCES.md anwenden; gemeinsames Register des aktuellen Geräts pflegen.
