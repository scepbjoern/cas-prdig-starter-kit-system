# Camunda 8 Run – natives Kursprofil

## 1 Zweck und Prüfstand

Stand 01.12.2026, preview.12. Eigener Workflow-Dienst für lokale Prototypen, **Camunda 8 Run ohne Docker**. Der Agent übernimmt Einrichtung und technische Prüfung; Menschen wählen fachliche BPMN-Abläufe und nehmen sie ab. Kein Ersatz für das eigene PRD, Schnittstellen oder eine Produktionskonfiguration.

Erprobter Ausgangsstack: Windows x64, Camunda 8 Run **8.10.12**, gebündeltes Temurin **25.0.5.1**, H2. Im vorausgehenden Praxistest liefen Start/Stopp/Wiederanlauf, BPMN-User-Tasks, persistente Aufgabenbelege und ein separater Node-Worker (Node 24.22.3/npm 11.19.1) gegen einen ERP-Mock und Portal-Testempfänger. Ein anschliessender Windows-Praxistest bestätigt auch einen vollständigen technischen Durchstich mit echtem Portal, Worker und ERP-Mock nach gezielter Firewallklärung. Das ist kein erneuter Kompletttest dieses Profilhelfers; macOS, weitere Geräte und fachliche Gruppenabnahme bleiben offen. Der Profilprüfstand steht in VALIDATION.md des Kits.

## 2 Einrichten

1. Architektur, Dienstports und gewählten Umfang lesen; keinen Web-Next-Bootstrap in dieses System kopieren. Fehlende/abweichende Betriebsbedingungen klären. Unterlagen und Profilversion im Systemarchitekturplan festhalten.
2. Passendes Herstellerpaket aus dem [Download-Center](https://downloads.camunda.cloud/release/camunda/c8run/8.10/) beziehen. Geprüftes Windows-Archiv: `camunda8-run-8.10-windows-x86_64.zip`, SHA-256 `4aac6ce7b17f06aa0ba3b63443402ed6019ea447bc6372a8d0f258b1f813f69f`. Downloadname allein fixiert keine Version: Inhalt und Prüfsumme prüfen. Bei Abweichung nicht als geprüften Stand verwenden, Version neu bewerten und nachtesten.
3. Unter `.local/camunda/` entpacken; erwartet wird `c8run-8.10.12/c8run.exe` mit `jre/bin/java.exe`. Keine separate globale Java-Installation nötig für dieses Paket. Die Laufzeit und relevante Umgebungsänderungen gemäss `docs/course/LOCAL-RESOURCES.md` registrieren. `.local/` bleibt ignoriert; keine Laufzeitarchive oder Datenbanken nach GitHub.
4. [Firewallhinweise](FIREWALL.md) vor dem ersten Start lesen und in die projektspezifische Startanleitung übernehmen. **Der gesamte Vorführverbund läuft auf demselben Rechner:** Portal, ERP-Mock, Worker und Camunda-REST kommunizieren per HTTP über TCP auf `127.0.0.1`. Jeder Vorführrechner startet seinen eigenen lokalen Verbund; kein Rechner stellt Camunda für die anderen bereit. Betriebsform: **lokal über Loopback, ohne eingehende Firewallfreigabe**. Abweichender Netzzugriff ist ein eigener Architekturauftrag.

## 3 Start, Stopp und Wiederanlauf

Aus dem System-Repository in PowerShell 7:

Zuerst die lesende Vorprüfung; `check` startet nichts und ändert keine Firewallregel:

```powershell
.\profiles\camunda-8-run\camunda.ps1 check
```

**Unmittelbar vor dem ersten Start:** Die Windows-Firewall bleibt aktiv. Fragt Windows nach Netzwerkzugriff für die gebündelte `java.exe`, **Freigabe verweigern – auch für private Netzwerke** («Abbrechen» bzw. «Nicht zulassen», je nach Dialog). Für diesen lokalen Verbund keine eingehende TCP-/UDP-Ausnahme anlegen. Zeebe kann intern UDP `17602` öffnen; das ist kein Grund für eine Freigabe aus dem Netzwerk. Meldet die Vorprüfung eine vorhandene Freigabe, zuerst die administrative Klärung nach [FIREWALL.md](FIREWALL.md) durchführen lassen, nicht den Helfer umgehen.

```powershell
.\profiles\camunda-8-run\camunda.ps1 start
Invoke-RestMethod http://127.0.0.1:8080/v2/topology
```

**Start erkennen:** Der Topologieaufruf liefert HTTP 200 und die erwartete Broker-/Partitionstopologie. Ein erfolgreicher Launcher allein genügt nicht; während des Hochlaufs den Aufruf erneut versuchen. Danach BPMN bereitstellen und Worker, ERP-Mock und Portal nach deren Anleitungen starten. Alle vereinbarten Health-/Bereitschaftsprüfungen müssen die richtigen Systemidentitäten und Bereitschaft bestätigen; anschliessend den fachlichen E2E-Ablauf prüfen. Bei Fehlern zuerst Ausgabe/Logs und Dienstzuordnung prüfen, nicht pauschal die Firewall freigeben.

```powershell
.\profiles\camunda-8-run\camunda.ps1 stop
```

Normaler Wiederanlauf: denselben `start`-Befehl in einem neuen Terminal verwenden, vorhandene H2-/Workflow-Daten behalten. `-Runtime` erlaubt einen ausdrücklich gewählten absoluten Laufzeitordner, `-Port` einen abgestimmten REST-Port. Management bleibt im erprobten Profil auf 9600; gRPC/Cluster verwenden TCP 17600–17602. Der Helfer bricht bei belegten Ports ab. Bei bereits laufendem Dienst Zustand prüfen statt eine zweite Instanz oder pauschale Prozessbeendigung auszulösen. Stop nur für die tatsächlich zugeordnete Laufzeit aufrufen.

Die Konfiguration bindet TCP an Loopback; **UDP 17602 wird in diesem Stand nicht dadurch auf Loopback beschränkt**, siehe FIREWALL.md. Lokale Demo-Anmeldung `demo`/`demo`, API ohne Authentifizierung, Autorisierung aus; keine vertraulichen Daten und keine Veröffentlichung dieses Entwicklungsdienstes im Netz. Der Agent weist den tatsächlich geprüften Zustand aus. Zurücksetzen lokaler Daten ist ein gesonderter Auftrag, kein normaler Startschritt.

## 4 BPMN ausprobieren und anbinden

`hello.bpmn` enthält eine neutrale User Task, keinen fachlichen Beispielprozess. Im aktuellen Desktop Modeler **c8run (local)** wählen, wenn die Verbindung bereit angezeigt wird. Andernfalls Self-Managed mit `http://127.0.0.1:8080/v2` und der zum lokalen Profil passenden Authentifizierung konfigurieren. Deploy, Instanz starten, Aufgabe in Tasklist übernehmen/abschliessen, Ergebnis in Operate prüfen. Bei anderem REST-Port die Verbindung entsprechend ändern. Alternativ automatisiert über REST deployen und prüfen.

Webportal und Worker sind eigene Bausteine gemäss Systemgrenzen und E2E-Verträgen. REST-Basis `/v2`, benötigte Jobtypen, IDs, Übergaben und Wiederanlaufverhalten aus den eigenen Anforderungen ableiten. Einen Testempfänger als solchen kennzeichnen; echter Portalverbund braucht einen eigenen Nachweis. Keinen ERP-/Portal-Fallcode in dieses neutrale Profil übernehmen.

## 5 Andere Plattformen und Quellen

Camunda bietet native macOS-/Linux-Pakete. Dort passenden Herstellerstart und Firewallbedingungen separat prüfen, nicht den Windows-Helfer oder dessen Prüfnachweis übertragen. Kein stiller Docker-Ausweichweg. Der Agent hält fehlende Plattformprüfung offen.

Herstellerquellen, geprüft am 30.11.2026: [Run-Überblick](https://docs.camunda.io/docs/self-managed/quickstart/developer-quickstart/c8run/), [Installation](https://docs.camunda.io/docs/self-managed/quickstart/developer-quickstart/c8run/install-start/), [Konfiguration/API](https://docs.camunda.io/docs/self-managed/quickstart/developer-quickstart/c8run/configuration/), [Modeler-Verbindung](https://docs.camunda.io/docs/components/modeler/desktop-modeler/connect-to-camunda-8/). Profilversion bewusst pflegen, keine ungeprüfte latest-Aktualisierung.


## 6 Übergabe an den gemeinsamen Vorführstarter

Die Befehle oben dienen der Einrichtung und technischen Einzelprüfung. Für die Vorführung mit den übrigen Systemen bündelt der E2E-Agent sie gemäss [Multi-Repo-Anleitung](https://github.com/scepbjoern/cas-prdig-starter-kit-e2e/blob/main/docs/MULTI-REPO.md) in einer projektspezifischen ausführbaren Starter-Datei mit einem Startaufruf. Der E2E-Starter prüft seine Benutzer-Shell und die benötigte PowerShell 7 für diesen nativen Helfer; kein Verlass auf das aktuelle Terminalverzeichnis oder dessen PATH. Unter Windows den Einstieg auch aus dem Benutzerordner prüfen, gegebenenfalls aus Windows PowerShell 5.1 nach PowerShell 7 delegieren.

Über vorhandene Systemhelfer: Laufzeit starten, Topologie prüfen, passendes BPMN deployen oder vorhandenen passenden Stand verifizieren, dann Anwendungsdienste in bestätigter Reihenfolge starten. Frischen isolierten Datenbestand vom Wiederanlauf mit vorhandenen Daten und Deployment unterscheiden. Keine privaten Tokens im Manifest; Partner erhalten dasselbe passende lokale Dienstgeheimnis. Nach tatsächlicher Bereitschaft alle benötigten URLs gemeinsam anzeigen, insbesondere Tasklist und Operate getrennt neben Portal, weiteren Systemoberflächen und Health-Links. Der Stoppweg muss auch das selbst gestartete native Camunda über den Helfer beenden; vorhandene fremde Dienste erhalten. Vorprüfung, Start/Stopp und fachlicher Durchstich getrennt belegen. Die zentrale Firewallregel gilt unverändert auch vor diesem gebündelten Erststart.

Die E2E-Übergabe umfasst passende Einstiege für Windows **und macOS**, gegebenenfalls mit gemeinsamem technischen Kern. Vorhandene native Helfer, Pfade und Laufzeiten je Plattform berücksichtigen; Windows-PowerShell-/Firewallbefehle nicht auf macOS übertragen. Startaufruf, URL-Anzeige und Stoppweg je Plattform bereitstellen; bei fehlender Testumgebung die ausstehende Plattformprüfung ausdrücklich nennen.
