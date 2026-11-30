---
name: review-prd
description: "Prüft ein System-PRD unabhängig von dessen Erstellungsdialog auf fachliche Klarheit, Testbarkeit und Konsistenz."
---

# review-prd


Arbeite in einem frischen Kontext, der das PRD nicht mitgestaltet hat. Lies PRD, Prototype Brief, zugehörige E2E-Verträge und benötigte Design-/Architekturgrundlagen, nicht den Erstellungsdialog.
Verwende prime und das unabhängige Review-Profil aus docs/course/MODEL-POLICY.md: Astra in Codex beziehungsweise verfügbares Carbon in Antigravity bevorzugen; dokumentierte Alternativen bei begrenztem Zugang oder Kontingent nutzen.
Prüfe Systemgrenze, klare Nutzeraufgaben, widerspruchsfreie Regeln/Daten, Prioritäten, prüfbare Akzeptanzkriterien und relevante featureübergreifende Szenarien. Prüfe die im PRD festgehaltene Planungstiefe: standardmässig den gesamten bestätigten Prototypumfang detailliert; spätere Stufen nur bei bewusst gewähltem Modus grob. Fehlende stabile IDs für einzelne Anforderungen, Kriterien, Testszenarien und Fähigkeiten benennen. Keine fremden Unternehmensanforderungen hineinprüfen.
Liefere priorisierte Befunde mit Fundstellen, Auswirkung und Korrekturvorschlag nach REVIEW.md. Keine Produktionsanforderungen oder vollständige technische Taskplanung hineinprüfen. Nicht selbst das PRD umschreiben.

## Ergebnis und Weiterweg

Speichere den Review tatsächlich unter docs/ nach templates/shared/REVIEW.md, mit geprüften Revisionen, stabilen Befund-IDs und Fundstellen. Sichere ihn gemäss commit samt geprüftem Push und verlinke den Bericht.

Bei relevanten Befunden oder offenen Entscheidungen: Bitte die Studierenden, zurück in den ursprünglichen System-Planungschat mit create-prd zu wechseln und dort @integrate-prd-review samt Berichtspfad aufzurufen. Der Autorenagent arbeitet technische Korrekturen ein und klärt fachliche Entscheidungen mit ihnen. Benenne diese Entscheidungen kurz. Ohne relevante Befunde keinen künstlichen Korrekturzyklus verlangen; trotzdem zur fachlichen Bestätigung in den ursprünglichen System-Planungschat zurückführen. Dort folgt der nächste vereinbarte Schritt (bei GUI Design, danach Systemarchitektur); nicht im Reviewchat weiterplanen. Prüfergebnis, nicht ausgeführte Tests und menschliche Zustimmung getrennt ausweisen. Kein erfundener Chattitel und keine ungeprüfte Behauptung eines gespeicherten Berichts.

## Moodle-Übergabe

Nutze die Abschlussregel und die direkten Links aus der Kapitelzuordnung in docs/course/PIV-WORKFLOW.md. Kapitel 4.4, zurück zum ursprünglichen System-Planungschat mit create-prd; dort integrate-prd-review mit Berichtspfad und fachliche Entscheidungen. Nicht selbst in Design oder Architektur fortsetzen.
