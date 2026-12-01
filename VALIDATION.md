## Nachprüfung 0.1.0-preview.13 – 01.12.2026

- 17 Werkzeugtests bestanden (Common 9/E2E 5/System 3, einschliesslich elf simulierter Firewallfälle im Systemtest). Common über tools/distribute.mjs verteilt; beide Manifeste mit 34 Dateien konsistent. 47 Skill-Frontmatter und Git-Diffs geprüft. Keine Laufzeit-/Werkzeugänderung dieses Pakets.
- Statischer Fallabgleich: Befundnummer ohne Issue, verständlicher Fehler mit Prüfnachweislink, Gesamtbau versus einzelner Feature-Chat, unbekannter Chattitel, mehrere betroffene Features, vorhandener eindeutiger versus offener Vertrag, fehlende Systemabschlussarbeit versus vollständig gesicherte Systeme. Keine neue Issue-Pflicht, keine erfundenen Titel, keine automatische Fremdchat-Abstimmung und keine Übernahme fremder Systemimplementierung.
- Moodle-Entwurf auf aktueller Livequelle: 8.2–8.5, Camunda-Abgrenzung in 6.5 und Update-/Chat-Hinweis in 9.6 nachgeführt. 89 Links erhalten, elf geschlossene Abschnitte, 50 Unterüberschriften mit Leerabsatz und interne Ziele geprüft. Tatsächliche Speicherung/Liveprüfung ist im internen Publikationsnachweis dokumentiert.
- Dies ist eine Anweisungs-/Werkzeugprüfung, kein neuer autonomer Modelltest und kein neuer fachlicher E2E-Lauf. Windows-/macOS- und Startergrenzen aus preview.10–12 gelten weiter; keine studentischen Projekte automatisch migriert. Technischer Praxisnachweis bleibt von menschlicher Gruppenabnahme getrennt.

## Nachprüfung 0.1.0-preview.12 – 01.12.2026

- Reine Präzisierung der Plattform-/Zielvorgabe: Skills, README, Multi-Repo-Anleitung und Profile auf Windows plus macOS abgeglichen; keine Werkzeug-/Laufzeitänderung. Prüfungen aus preview.11 bleiben anwendbar. Kein macOS-Test durchgeführt, kein konkreter studentischer macOS-Starter hier erzeugt oder als lauffähig bestätigt. E2E-Agents müssen beide passenden Einstiege erstellen und tatsächlichen Prüfstand je Plattform nennen.

## Nachprüfung 0.1.0-preview.11 – 01.12.2026

- E2E-Skills/Anleitung verlangen einen projektspezifischen ausführbaren Starter. Bestehendes tools/solution.mjs und die Profilprogramme sind unverändert; keine neue universelle Camunda-/Web-Orchestrierung als getestet ausgegeben. Web- und Camunda-Profil unterscheiden allgemeine Starteranforderungen von stackabhängigen Vorbedingungen.
- Synthetische Zwei-System-Probe mit dem bestehenden Kurswerkzeug: eigener Node-Einstieg aus einem fremden Benutzerverzeichnis, Projektpfad mit Leerzeichen, explizite Node-Laufzeit 24.11.0. Unter Windows PowerShell 5.1 und PowerShell 7 jeweils Vorprüfung, gemeinsamer Start mit zwei HTTP-200-/Systemidentitätsprüfungen, gesammelte URLs, Stopp und Freigabe der eigenen Ports bestanden. Ein externer Fehler (Exitcode 17) brach jeweils vor dem Folgeschritt ab. Keine persönlichen Anwendungen/Daten geändert; eigene Probeprozesse beendet und Fixture entfernt.
- Gesonderter .ps1-Dateieinstieg: Vorprüfung unter PowerShell 7 bestanden; Windows PowerShell 5.1 blockierte die Datei wegen der Ausführungsrichtlinie. Richtlinie unverändert gelassen. Der Node-Einstieg ist ein anderer unterstützter Einstieg; dies ist kein erfolgreicher .ps1-Test unter 5.1. Die tatsächliche Benutzerumgebung muss projektspezifisch geprüft werden.
- Bestehende Tests: System drei (einschliesslich elf simulierter Camunda-Firewallfälle), E2E fünf bestanden. Skill-Frontmatter, relative Dokumentlinks und Diffs geprüft. Common-Dateien unverändert auf preview.9.
- Grenzen: keine erneute fachliche Durchstichprüfung, keine produktive Dateninitialisierung/Tokenwiederaufnahme, kein nativer Camunda-Start/-Stopp in der neutralen Probe, kein macOS-/Linux-Test und kein autonomer Modelltest zur Erzeugung eines vollständigen Starters. Die Surface-Rückmeldung zum nachträglichen Start-PLZ01.ps1 ist ein Nutzerbefund; das Skript wurde nicht unabhängig geprüft. Der bestehende private technische Verbundnachweis bleibt davon getrennt.

## Nachprüfung 0.1.0-preview.10 – 01.12.2026

- System-Kit: drei Tests bestanden, darunter elf simulierte Firewallzustände (UDP-/Alle-Protokolle-Freigabe, aktive/inaktive Profile, TCP, Gegenstelle Loopback, fremde Anwendung, deaktivierte/ausgehende/blockierende Regel, deaktivierte Firewall, eingehend erlaubender Standard). Java-Pfad, Profile und administrative Klärung geprüft; simulierte Zustände unverändert. PowerShell-Syntax geprüft. E2E-Kit: fünf bestehende Tests bestanden.
- Aktualisierten Camunda-Helfer auf Windows mit vorhandener Camunda-8.10.12-Laufzeit im Modus check tatsächlich ausgeführt: Pfad und grundlegende Firewallbedingungen bestanden. Kein Dienst gestartet/gestoppt, keine Firewallregel geändert. Common-Verteilvorschau bestätigt 34 unveränderte Dateien je Kit, weiterhin Common preview.9.
- Erststart-Anleitung gelesen: Gesamtverbund pro Rechner, Windows-Netzwerkfreigabe auch privat verweigern direkt vor dem Start, UDP-Socket nicht mit Freigabebedarf verwechseln, Erfolg über Topologie/Health und fachlichen Ablauf prüfen, vorhandene Regel separat administrativ klären. init-project benötigt keinen Firewallzusatz, da es keinen Dienst startet; bootstrap-system, build-system, implement-feature, Systemarchitekturplanung und validate-e2e referenzieren das zentrale Profil.
- Interner Praxisnachweis eines vollständigen technischen Windows-Verbundlaufs mit echtem Portal/Workflow/ERP-Mock nach gezielter Regelklärung ausgewertet. Tatsächlich verwendete projektspezifische Startanleitung abgeglichen: Ablehnen der Erststart-Abfrage fehlte; vorhandene Freigabe wurde zu pauschal als zu deaktivieren beschrieben. Projektspezifische Helfer/Anleitungen werden durch ein Kursupdate nicht automatisch migriert.
- Grenzen: kein erneuter kompletter Camunda-Start-/BPMN-/E2E-Lauf mit dem geänderten Kurshelfer, kein tatsächlicher neuer Windows-Firewalldialog, kein neuer Modell-Dialogtest, kein macOS- oder Zweitgeräte-Netzabschirmungstest. Grundcheck ist keine vollständige Regel-/Gruppenrichtlinienanalyse. Der technische Praxisnachweis ersetzt keine fachliche Gruppenabnahme.

## Nachprüfung 0.1.0-preview.9 – 01.12.2026

- 16 bestehende Werkzeugtests bestanden (Common 9/E2E 5/System 2). Werkzeuge und Profile unverändert; gemeinsame Anweisungen über den vorhandenen Verteilweg übernommen, 34 Manifestdateien je Ziel.
- E2E-Skill und Anleitung gegen folgende Situationen gelesen: Kurzaufruf mit unvollständigem Entwurfsmanifest, erreichbare beziehungsweise fehlende Systemstände, laufende lokale Arbeit, native separat gestartete Dienste, Systemfehler mit Rückübergabe, Wiederaufnahme/Nachtest und fehlender Nachweis auf weiteren Geräten. Vorbereitung und E2E-Prüfung sind beauftragt; Systemcode und fachliche Abnahmen werden nicht übernommen. Dies ist eine statische Anweisungsprüfung, kein ausgeführter Modell-Dialogtest.
- Skill-Frontmatter, Common-Manifeste, Git-Diffs und Moodle-Entwurf mit 8.1–8.6 geprüft. 50 Unterüberschriften, elf geschlossene Abschnitte und interne Sprungziele im Entwurf konsistent. Der echte Drei-System-Durchstich und die studentische Nutzung des Kurzaufrufs sind noch zu erproben. Kein neuer Camunda-/macOS-/Mehrgeräte-Verbundnachweis; Grenzen aus preview.8 gelten weiter.

## Nachprüfung 0.1.0-preview.8 – 30.11.2026

- 16 Werkzeugtests bestanden: Common 9, E2E 5, System 2. Sechs neue Registertests prüfen parallele Prozesse, Gerätebindung, Git-Ausschluss, Pfad-/Verknüpfungsschutz und protokollierte Einstellungsänderungen. Testfixtures nach dem Lauf entfernt; keine persönlichen Projektbestände bereinigt.
- Common über den bestehenden Verteilweg verteilt; Manifeste, Skill-Frontmatter, SVG-XML, Moodle-Sprungziele und Git-Diffs geprüft. Gesamtbau/Weiterverwendung, Chatgrenzen, konkrete menschliche nächste Handlung und Bereinigung in den Quellen abgeglichen. Keine neuen autonomen Modell-Dialogtests; Befolgung aller Regeln bleibt praktisch nachzuprüfen.
- Camunda-Profil aus der bereits erprobten nativen Windows-Umgebung abgeleitet: Camunda 8 Run 8.10.12 mit gebündeltem Java, H2, Start/Stopp/Wiederanlauf und fachlichem Workflow. Archivhash und lesender Topologie-/Firewallgrundcheck erneut geprüft. Neuer PowerShell-Helfer syntaktisch und auf Abbruch bei belegten Ports geprüft; kein frischer kompletter Start-/Deploy-Durchlauf mit diesem Helfer, da die Benutzerumgebung läuft. Neutrales BPMN-Beispiel XML-geprüft, noch nicht separat deployt. macOS und echter Portalverbund nicht nachgewiesen. Keine Firewall oder laufende Anwendung geändert.

# Prüfstand – System

## Nachprüfung 0.1.0-preview.7 – 30.11.2026

- Zehn bestehende Werkzeugtests bestanden: Common 3, E2E 5, System 2. Beide verteilten Common-Manifeste stimmen für je 29 Dateien; 44 Skill-Dateien mit gültigem Frontmatter geprüft.
- Rollen- und Kapitelzuordnung gegen die Kursanleitung abgeglichen: 23 unterschiedliche Moodle-Sprungziele vorhanden. E2E → System, Review → Autor, Systemplanung → Featureaufteilung und beide Bauwege auf konsistente Anweisungen geprüft. Hilfsskills erzeugen keinen neuen Pflichtstopp.
- Wiederanlauf und visuelle Designprüfung für Gesamtbau und Feature-Weg verankert; Umfang der Nachprüfung richtet sich nach der Änderung. Eigene Testprozesse, Benutzerlaufzeit und bestehende Daten berücksichtigt. Das Webprofil und Anwendungscode wurden nicht geändert.
- Git-Diffs auf Formatfehler und versehentliche Übernahme privater Testfalldaten geprüft. Dies sind Werkzeugtests und eine statische Anweisungs-/Linkprüfung, kein neuer ausgeführter Modell-Dialogtest oder garantierter Befolgungsnachweis aller Modelle. Neue Praxiserprobung der Skill-Ergänzungen steht aus.


## Nachprüfung 0.1.0-preview.6 – 26.11.2026

- Zehn bestehende Kit-Tests bestanden: Common 3, E2E 5, System 2. 44 Skill-Dateien mit Frontmatter; 19 Vorlagendateien einschliesslich Common-Kopien mit nummerierten Abschnitten; Design-Asset identisch zur Vorlage.
- Common-Verteilung: 29 Dateien je Kit, Manifestprüfung ohne Abweichungen. Git-Diff-Formatprüfung und Abgleich öffentlicher Quellen ohne private Testfalldaten.
- Webprofil: Auflösung im Lockfile entspricht exakt dem isoliert getesteten Stack vom 26.11.: Node 24.22.3/npm 11.19.1, Next 16.4.6, React 19.3.1, TypeScript 6.0.3, Playwright 1.65.1 und passende Types. Bootstrap, Installation, Typprüfung, Produktionsbuild, API/Frontend und vorhandener Kurs-Browsertest bestanden. Keine optionalen DB/Auth-Module, macOS oder echte Mehrsystem-Fachanwendung mitgetestet.
- Zwei Bauwege in Mermaid/SVG und Anleitungen abgeglichen; SVG-Zusammenfassungen 1/3/5 samt identischen Unterrichtsansichten 1/3 gerendert und visuell geprüft. Bestehende Dateinamen bleiben kompatibel.
- build-system inhaltlich gegen Mock-Gesamtbau, Nicht-Mock-Versuch, vorhandene Anwendung, fehlende Quellen, fachlichen Konflikt, fehlenden Partner und Pushfehler geprüft. Das ist eine Anweisungsprüfung, kein autonomer Modell-Praxistest des neuen Skills. Der menschliche Durchlauf und die spätere echte E2E-Integration stehen weiterhin aus.

## Nachprüfung 0.1.0-preview.5 – 26.11.2026

- npm test: 2 vorhandene Tests bestanden; insgesamt zehn in Common/E2E/System.
- Paketweit 43 Skill-Dateien auf Name/Beschreibung und konsistente Sicherungsanweisung geprüft; 13 unterschiedliche Markdown-Vorlagen auf fortlaufende Abschnittsnummern, Design-Asset auf Gleichheit geprüft.
- Common-Dateien über tools/distribute.mjs verteilt; Manifestprüfung in beiden Ziel-Kits bestanden. Git-Diffs auf unbeabsichtigte Änderungen und Formatfehler geprüft.
- Inhaltlicher Abgleich: Review mit/ohne Befunde, fachliche Zustimmung nach Integration, Speicherauftrag gegenüber offenem Dialog, fehlender Pushzugriff, bestehende Systemkonfiguration und Startplan gegenüber tatsächlichem E2E-Lauf. Dies ist eine Anweisungsprüfung, kein ausgeführter Modellvergleich.
- Neuer menschlicher Systemplanungsdurchlauf und Antigravity-Praxistest stehen aus. Vorhandene Tests bestätigen Werkzeuge und Schutzmechanismen; sie belegen keine garantierte Befolgung jeder Dialogregel durch alle Modelle.

## Nachprüfung 0.1.0-preview.4 – 25.11.2026

Alle zehn automatisierten Tests bestehen: Common 3 (einschliesslich zwei neuer Integritätsprüfungen), E2E 5, System 2. Geprüft: frische Git-Klone mit LF/CRLF, Migration alter Byte-Manifeste, Erkennung und Überschreibschutz echter Änderungen sowie Erhalt eigener Planungsdateien. Beide verteilten Manifeste stimmen für alle 28 Common-Dateien. 43 Skill-Dateien auf Frontmatter geprüft.

Die Dialogänderungen beruhen auf einem menschlichen define-prototype-Praxistest und wurden gegen die bestätigten Regeln gelesen. Kein neuer unabhängiger Verhaltensnachweis der überarbeiteten Planungsskills; der nächste menschliche Durchlauf beginnt bei Solution Architecture. macOS und Antigravity weiterhin nicht nachgetestet.

Windows / Node 24.11.0, 13.11.2026.

- Zwei Bootstrap-Tests bestanden: reale E2E-Commit-Grundlagen, Vorschau ohne Schreiben, erfolgreicher Aufbau, Schutz vorhandener Dateien sowie Abbruch bei fehlendem Vertrag oder Design.
- Neutrales Webprofil mit festgelegter Abhängigkeitsauflösung in ein separates Testprojekt übernommen; npm ci, TypeScript, Produktionsbuild und Browserprüfung bestanden.
- Die anschliessende separate Einkaufsdemo besteht TypeScript/Build und zwei Playwright-Tests in Microsoft Edge. Auswahl/Freigabe, unveränderter anderer Datensatz, Health-Identität und schmale Ansicht geprüft.
- Ein beim ersten Browserlauf gefundener JSON-Importfehler wurde im Profil korrigiert und erfolgreich nachgeprüft.

Das neutrale Profil ist geprüft, zusätzliche Auth-/Datenbank-/Upload-/KI-Integrationen sind noch keine geprüften Module dieser Preview. Andere Stacks, macOS, Antigravity, vollständige mehrpersonale PIV-Durchläufe und Computer Use im Verbund sind noch praktisch zu erproben.

Die Demo ist synthetisch und separat. Sie wird nicht automatisch in ein Gruppenprojekt kopiert. Erfolgreiche technische Prüfungen sind keine menschliche Abnahme.
