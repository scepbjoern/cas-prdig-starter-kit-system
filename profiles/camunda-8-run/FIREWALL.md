# Windows-Firewall für das lokale Camunda-Profil

## 1 Vor dem ersten Start

Der gesamte Vorführverbund läuft auf demselben Rechner. Portal, ERP-Mock, Worker und Camunda-REST kommunizieren per HTTP über TCP auf `127.0.0.1`; jeder Vorführrechner startet seinen eigenen Verbund. Die Betriebsform lautet **lokal über Loopback, ohne eingehende Firewallfreigabe**.

**Die Windows-Firewall bleibt aktiv. Wenn Windows beim Start nach Netzwerkzugriff für die gebündelte `jre/bin/java.exe` fragt, die Freigabe verweigern – auch für private Netzwerke.** Je nach Dialog «Abbrechen» oder «Nicht zulassen» wählen. Diesen Hinweis in jeder abgeleiteten Startanleitung unmittelbar vor den ersten Startbefehl setzen. Keine Freigabe als normalen Einrichtungsschritt empfehlen.

Zeebe kann in Camunda 8 Run 8.10.12 intern einen UDP-Socket auf Port `17602` an allen Adressen öffnen. TCP-Loopback-Einstellungen beseitigen das nicht. Dieser interne Socket ist **keine Voraussetzung für eine eingehende UDP-Freigabe**. Nicht behaupten, UDP sei an Loopback gebunden. [Versionsbezogener Quellverweis](https://github.com/camunda/camunda/blob/8.10.12/zeebe/atomix/cluster/src/main/java/io/atomix/cluster/messaging/impl/NettyUnicastService.java).

## 2 Vorhandene Regeln lesend prüfen

`camunda.ps1 check` und `start` prüfen die aktiven Firewallprofile auf aktivierte Firewall und eingehenden Standard-Block sowie aktive eingehende UDP-/Alle-Protokolle-Freigaben für genau die gebündelte Java-Datei. Eine explizite Freigabe kann den Standard-Block übersteuern ([Microsoft](https://learn.microsoft.com/en-us/windows/security/operating-system-security/network-security/windows-firewall/rules)). Der Helfer ändert keine Regeln.

Bei einem Treffer stoppt **der Starthelfer** vor dem Camunda-Start. Seine Meldung nennt den absoluten Java-Pfad, Regelname, betroffene Profile und administrative Klärung. Das bedeutet nicht, dass Camunda eine UDP-Freigabe zum Funktionieren braucht. Meldung an den Agenten bzw. die zuständige Windows-Administration geben; weder die Firewall ausschalten noch den Prüfschritt umgehen.

Der Check ist keine vollständige Firewallanalyse: portweite Regeln für beliebige Anwendungen, Gruppenrichtlinien, alternative Schreibweisen von Anwendungspfaden und Netzwerkfilter können zusätzliche Prüfung erfordern. Inaktive Profile werden nicht als aktueller Startblocker gewertet; nach Netzwerk-/Profilwechsel erneut prüfen. Eine Listenerliste oder ein erfolgreicher `check` allein beweist keine Netzabschirmung.

## 3 Gezielte administrative Klärung und Nachtest

Der Agent beziehungsweise die Administration identifiziert die betroffene Regel eindeutig und zeigt Anwendungspfad, Profile und vorherigen Zustand. **Eine Regeländerung ist ein separater, ausdrücklich freigegebener Schritt.** Falls nötig, den konkreten geprüften Administratorbefehl für genau diese Regel bereitstellen; keine pauschale Änderung aller Java-Regeln. Gruppenrichtlinien respektieren. Änderungen gemäss `docs/course/LOCAL-RESOURCES.md` im gerätelokalen Register als `setting` mit vorherigem Zustand und Wiederherstellungsweg erfassen, auch wenn die Person den Befehl ausführt.

Im dokumentierten Windows-Praxistest verweigerte der Starthelfer wegen einer breiten eingehenden UDP-Freigabe im privaten Profil den Start. Nach gezielter Deaktivierung genau dieser Regel bestand der vollständige technische E2E-Durchstich mit echtem Portal, Worker und ERP-Mock. Das ist ein Praxisbeleg für diese Konfiguration, keine pauschale Plattformgarantie oder fachliche Abnahme. Der interne Beleg ist im Maintainer-Nachweis vom 01.12.2026 festgehalten; private Fallunterlagen werden nicht im öffentlichen Profil veröffentlicht.

Nach der Klärung `check` erneut ausführen, nativ starten und die Topologie unter `http://127.0.0.1:8080/v2/topology` sowie die projektspezifischen Health-Endpunkte prüfen (siehe [Startanleitung](PROFILE.md#3-start-stopp-und-wiederanlauf)). Danach fachlichen Ablauf, Stopp und Wiederanlauf prüfen. Ein Gegentest von einem anderen Gerät zur Netzabschirmung ist ein eigener Nachweis; er wurde mit dieser Profilkorrektur nicht ausgeführt. Bei nicht erfüllbaren Vorgaben klären statt Docker still einzusetzen.

## 4 Später bereinigen

Aktuelle Regel und protokollierten Zustand vergleichen. Nicht blind eine UDP-Freigabe wieder aktivieren. Projekt-exklusive selbst angelegte Regeln gegebenenfalls gezielt entfernen; fremde oder inzwischen geänderte Regeln auslassen und erläutern. Gemeinsam genutzte Laufzeiten und globale Firewalleinstellungen bleiben unberührt.
