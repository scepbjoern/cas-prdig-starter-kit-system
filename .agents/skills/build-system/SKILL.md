---
name: build-system
description: "Baut den ausgewählten Systemumfang zusammenhängend, auch als begrenzten Bauversuch; startet, prüft und übergibt das Ergebnis zur menschlichen Abnahme."
---

# build-system

## 1 Rolle und Auftrag bestimmen

Arbeite im neuen Implementierungschat, getrennt vom System-Planungsdialog. Falls du selbst die fachliche Systemplanung in diesem Chat erstellt hast, nenne den nötigen neuen Chat und bereite eine knappe Übergabe vor, statt hier zu implementieren. Ein Skill-Wechsel allein schafft keinen getrennten Kontext.

Lies README.md, AGENTS.md, project.json, das bestätigte PRD, System Architecture, gegebenenfalls Design Brief, aktuelle Feature-Issues und die tatsächlich erreichbaren E2E-Verträge. Verwende prime bei Bedarf. Prüfe Zielrepository, System-ID, Quellenrevisionen, vereinbarten Umfang und relevante Szenarien. Fehlender Feature Plan ist kein Hindernis; keine künstlichen Einzelpläne erzeugen. Fehlende oder widersprüchliche fachliche Grundlagen gezielt klären, keinen unbestätigten Entwurf still als Bauauftrag behandeln.

Leite aus bestätigten Unterlagen und gewählten Issues den konkreten Bauumfang ab und nenne ihn zu Beginn. Mocks werden normalerweise insgesamt gebaut; auch andere Systeme dürfen den ausgewählten Umfang zusammenhängend bauen. Ein vereinbarter begrenzter Versuch bleibt als solcher gekennzeichnet, wird aber nicht still auf einen einzelnen technischen Nachweis reduziert. Einen solchen Spike nur als eigenen Auftrag vereinbaren. Nur bei echter Unklarheit nachfragen. Ein ausdrücklich vereinbarter anderer Auftrag geht vor; keine automatische Implementierung aller zurückgestellten Wünsche. Bei einem Bauversuch Aufwand begrenzen (beispielsweise etwa 30 Minuten, sofern nicht anders vereinbart); nach Ablauf einen ehrlichen Zwischenstand liefern, keine Vollständigkeit behaupten.

## 2 Arbeitsstand schützen und einrichten

Prüfe Git-Status, aktuellen Branch und Remote. Erhalte fremde Änderungen, bestehende Anwendung, Daten und Konfiguration. Kein Reset, pauschales Überschreiben oder unnötiger Neubau. Ein Mock wird im System-Repository regulär weiterentwickelt. Ein reiner Bauversuch erhält im selben Repository einen eigenen Versuchsbranch (in Codex codex/…); bei paralleler Nutzung oder nötiger Isolation einen eigenen Worktree, eigene Testports und synthetische Testdaten. Nicht den Branch unter einem anderen laufenden Agenten umschalten. Keine zusätzliche Ablageorganisation von Studierenden verlangen.

Erzeuge bei fehlendem technischen Fundament mit bootstrap-system den passenden Startpunkt, danach kehre zu diesem Gesamtbauauftrag zurück. Lies das zur Architektur passende datierte Profil (Web-Next oder Camunda 8 Run); bestehende Anwendungen weder neu bootstrappen noch ungefragt upgraden. Benötigte zusätzliche Pakete auf Kompatibilität prüfen. Das Profil allein ist keine Fachanwendung.

Bei nativem Camunda vor jedem Erststart die zentrale Start-/Firewallregel in profiles/camunda-8-run/PROFILE.md und FIREWALL.md anwenden und den Hinweis zur Windows-Abfrage unmittelbar vor den Startbefehl der eigenen Anleitung setzen; keine automatische Firewallfreigabe.

## 3 Zusammenhängend implementieren

Baue den gewählten Umfang in sinnvollen internen Schritten ohne einzelne plan-feature-Aufrufe und ohne Pflichtstopps nach technischen Tasks. Kleine offene technische oder gestalterische Details darfst du als sichtbar dokumentierte Annahmen entscheiden. Anforderungen, Schnittstellen, Datenhoheit, fachliche Kernregeln und bestätigte Betriebsform nicht still ändern. Bei einem echten Konflikt das Problem und Optionen erklären und die nötige Architekturentscheidung klären; einen alternativen Lauf nicht als Nachweis der vorgegebenen Umgebung ausgeben. Echte fachliche Konflikte gezielt zur Entscheidung zurückgeben; die führende Planung bleibt im System-Planungschat.

Fehlende Partnersysteme dürfen für die lokale Probe simuliert werden. Halte Simulation und realen Verbund ausdrücklich auseinander. Für Mock-Gesamtbau entstandenen Code behalten und auf spätere konkrete Änderungsaufträge gezielt verbessern. Ein Versuchsstand wird nicht automatisch in den gemeinsamen Zielbranch gemergt. Nach Prüfung von Umfang, Verträgen, Architektur, Startbarkeit und fachlichen Kriterien darf die verantwortliche Person auch Nicht-Mock-Code bewusst als Grundlage übernehmen. Übernahme und offene Nachweise dokumentieren; keine rückwirkend erfundenen Feature-Pläne und kein Pflichtneubau. Kleine Korrekturen direkt, grössere/unklare Erweiterungen nach passender Planung auf bestehender Basis umsetzen.

## 4 Starten, prüfen und nachbessern

Leite Prüfungen aus den vorhandenen Anforderungs-, Szenario- und Issue-IDs ab. Nutze passende Typ-/Build-Checks, starte die Anwendung tatsächlich und prüfe Health, relevante API-/Vertragsfälle und bei GUI zentrale Bedienabläufe mit Playwright oder Computer Use. Erwartetes und beobachtetes Verhalten vergleichen. Ein erfolgreicher Build allein ist kein Laufnachweis.

Behebe Fehler innerhalb des Auftrags und wiederhole die betroffenen Prüfungen. Keine Kriterien abschwächen, Tests entfernen oder nicht ausgeführte Prüfungen als bestanden darstellen. Nicht verfügbare Prüfmittel, verbleibende Fehler, dokumentierte Annahmen und noch simulierte Partner offen nennen. Kein vollständiger E2E-Nachweis aus einer lokalen Simulation ableiten. Der Implementierer validiert selbst; kein zusätzlicher Pflichtreview oder unabhängiger Validator.

## 5 Sichern und verständlich übergeben

Nutze document und die vorhandene Vorlage templates/shared/TEST-EVIDENCE.md für knappe Start-/Bedienhinweise und tatsächliche Prüfnachweise mit Revision, Umgebung, Testdaten und stabilen IDs. Pflegst du einen Versuchsstand, kennzeichne ihn als solchen; reguläre Feature-Issues nicht allein deshalb als erledigt schliessen. Fachliche Abnahme darf nur die verantwortliche Person erteilen.

Prüfe eigene Ergebnisänderungen, committe sie gezielt und pushe selbständig auf den vorgesehenen GitHub-Branch gemäss den gemeinsamen Sicherungsregeln und Skill commit; prüfe den Remote-Stand. Keine Geheimnisse oder Echtdaten veröffentlichen. Fremde Arbeit und ausdrücklich lokale Aufträge erhalten. Bei Pushproblemen Status «nur lokal gesichert», Grund und nächsten Schritt nennen.

Erkläre zum Abschluss verständlich und dem tatsächlichen Ergebnis angemessen: was funktioniert und fehlt; wie die Person das Ergebnis startet und selbst ausprobiert (bei GUI mit tatsächlicher URL); welche Annahmen und Prüfgrenzen bestehen; was sie als Nächstes tun soll. Ohne tatsächliche menschliche Zustimmung für den betreffenden Stand und Umfang: Status «Abnahme ausstehend», nicht eigenmächtig «abgenommen». Bereits bestätigten lokalen Umfang und offenen Verbundnachweis getrennt ausweisen.

Beim Mock: konkrete Fehler oder fehlendes vereinbartes Verhalten im Implementierungschat nachbessern; keine nachträgliche Pflichtplanung jedes Features. Bei Änderungen an Anforderungen, Design, Architektur oder Verträgen: zum System-Planungschat zurück, dort Unterlagen aktualisieren und anschliessend hier neu lesen. Beim Bauversuch: Erkenntnisse im Planungschat auswerten und über Übernahme, gezielte Nacharbeit oder Verwerfen entscheiden. Fehlende echte Partner sind ein offener Verbundnachweis, kein Grund zum Neubau der geprüften eigenen Funktionen. Auch Mocks brauchen passende Integrationsprüfungen und menschliche Abnahme.

## 6 Moodle-Übergabe

Nutze die Abschlussregel und die direkten Links aus der Kapitelzuordnung in docs/course/PIV-WORKFLOW.md. Kapitel 6.6 und 7.3: konkrete Abläufe selbst ausprobieren und fachlich beurteilen lassen. Gesamtbau nach 7.2 bewusst übernehmen und gezielt weiterführen; für grössere Erweiterungen bei Bedarf 7.1. Versuche zuerst gemäss 6.6 auswerten. Nach lokaler Bestätigung Kapitel 8 für E2E-Koordination nennen; Fehler hier, Planänderungen im Planungschat. Keine bereits erteilte lokale Bestätigung erneut verlangen.

## 7 Wiederanlauf und sichtbare Gestaltung nachweisen

Die verantwortliche Person muss die Anwendung auch nach einer Pause anhand der Anleitung selbst starten und beenden können. Unterscheide einmalige Einrichtung, normalen Wiederanlauf und bewusstes Zurücksetzen von Testdaten. Nenne die tatsächlich geprüfte Laufzeit, Konfiguration, Wahl bestehender Daten und Start-/Stoppbefehle. Keine Neuinstallation oder Datenrücksetzung als normalen Start voraussetzen. Bereits laufende eigene Prozesse/Portbelegung berücksichtigen; fremde Prozesse und vorhandene Daten schützen. Keine pauschale Beendigung aller Node-/Serverprozesse. Eigene Testprozesse nach der Prüfung beenden oder bei bewusst laufender Übergabe Zustand und gezieltes Beenden erklären. Form und Hilfsskripte projektspezifisch wählen; bestehende Dokumente knapp ergänzen.

Prüfe den beschriebenen Start, kontrolliertes Stoppen und erneuten Start mit bestehendem Testdatenbestand tatsächlich in der vorgesehenen Benutzerumgebung, auch aus einem neuen Terminal. Eine nur im Agenten gesetzte Laufzeit/PATH-Konfiguration darf nicht unbemerkt Voraussetzung bleiben. Die konkrete Server-/Laufzeitlösung nicht pauschal vorgeben. Bei späteren kleinen Änderungen betroffene Prüfungen wiederholen; keinen unveränderten Gesamtcheck erzwingen.

Bei GUI die tatsächlich gerenderte Oberfläche mit dem Design Brief und vorhandenen zulässigen visuellen Referenzen vergleichen: prägende Gestaltung, Informationsdichte, Navigation und Rückmeldungen. Funktionierende Klickabläufe allein belegen keine passende Gestaltung. Abweichungen beheben oder als offene Grenze benennen; keine menschliche Designabnahme erfinden.

Für Nebenressourcen, Systemänderungen und Bereinigung docs/course/LOCAL-RESOURCES.md anwenden; gemeinsames Register des aktuellen Geräts pflegen.
