# System Architecture

System-ID / Revision / E2E-Vertragsrevision:

## 1 Überblick für fachliche Entscheidungen
Aufgaben, Datenflüsse und fachliche Konsequenzen erklären. Diagramm: eigene Komponenten farblich hervorheben und in einer beschrifteten Systemgrenze zeigen, externe Systeme/Rollen zurückhaltend; kleine Legende und Beschriftung ergänzen die Farben. Interne Verbindungen von Schnittstellen über die Grenze unterscheiden. Auch im Text eigenen Bau-/Konfigurationsumfang von Beiträgen und Abhängigkeiten anderer Systeme trennen. Studierende beurteilen diese Konsequenzen.

## 2 Vorgaben für die Agents
Gewähltes Stackprofil oder Alternative, interne Bausteine, Zuständigkeiten, Datenmodell, API-Umsetzung, Konfiguration/Ports, Fehlerbehandlung und Teststrategie. Technische Tiefe so weit, dass andere Agents Features konsistent planen und implementieren können.

## 3 Gemeinsame Vorgaben
Verbindliche Interface/Data Contracts referenzieren. Lokale Datenhaltung und Testdaten dazu passend gestalten.

## 4 Aufbau, Betrieb und Änderungen
Minimaler Bootstrap, optionale Fähigkeiten nur bei Bedarf, Start-/Testbefehle, Review-Befunde und Auswirkungen von Änderungen.

Versionen mit Prüfdatum und Quelle: getestetes Kursprofil oder begründete Abweichung, Node/npm und Paketstände; geplante gegenüber tatsächlich geprüfter Laufzeit unterscheiden. Umsetzungsweg: Feature-PIV oder zusammenhängender Gesamtbau mit bewusster Übernahme und gezielten Änderungen.

Referenzen: Abschnittsnummern und stabile IDs für einzeln besprochene Anforderungen, Kriterien, Szenarien, Fähigkeiten, Entscheidungen und Befunde verwenden. Bestehende IDs erhalten; natürliche eindeutige Schlüssel nicht unnötig duplizieren. Siehe COLLABORATION.md (im Kit docs/course/).
