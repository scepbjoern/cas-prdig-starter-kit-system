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

Bei relevanten Befunden oder offenen Entscheidungen: Bitte die Studierenden, in den Chat zurückzuwechseln, in dem sie das PRD erarbeitet haben. Gib den kopierbaren Auftrag «@integrate-prd-review – Arbeite die Befunde aus [tatsächlicher Berichtspfad] in unser PRD ein und kläre offene fachliche Entscheidungen mit uns.» an. Der Bericht ist Eingabe, nicht der aufzurufende Auftrag; create-prd nicht erneut starten. Der Autorenagent arbeitet technische Korrekturen ein und klärt fachliche Entscheidungen mit ihnen. Benenne diese Entscheidungen kurz. Ohne relevante Befunde keinen künstlichen Korrekturzyklus verlangen; trotzdem zur fachlichen Bestätigung in den ursprünglichen System-Planungschat zurückführen. Dort folgt der nächste vereinbarte Schritt (bei GUI Design, danach Systemarchitektur); nicht im Reviewchat weiterplanen. Prüfergebnis, nicht ausgeführte Tests und menschliche Zustimmung getrennt ausweisen. Kein erfundener Chattitel und keine ungeprüfte Behauptung eines gespeicherten Berichts.

## Moodle-Übergabe

Nutze die Abschlussregel und die direkten Links aus der Kapitelzuordnung in docs/course/PIV-WORKFLOW.md. Zuerst Kapitel 4.4 lesen, dann zurück in den Chat, in dem das PRD entstand; dort @integrate-prd-review mit tatsächlichem Berichtspfad. Fachliche Entscheidungen dort klären. Nicht selbst in Design oder Architektur fortsetzen.
