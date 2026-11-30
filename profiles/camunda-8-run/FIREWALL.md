# Windows-Firewall für das lokale Camunda-Profil

## 1 Tatsächlichen Zustand prüfen

Im erprobten Camunda-8.10.12-Stand bindet Zeebes UDP-Dienst auf allen Adressen. TCP-Loopback-Einstellungen beseitigen das nicht. [Versionsbezogener Quellverweis](https://github.com/camunda/camunda/blob/8.10.12/zeebe/atomix/cluster/src/main/java/io/atomix/cluster/messaging/impl/NettyUnicastService.java). Deshalb die aktive Windows-Firewall und wirksame Regeln prüfen. Eine explizite Freigabe kann den eingehenden Standard-Block übersteuern; eine schmalere Regel allein hebt eine breite Freigabe nicht auf ([Microsoft](https://learn.microsoft.com/en-us/windows/security/operating-system-security/network-security/windows-firewall/rules)).

Der Agent ermittelt den absoluten Pfad **dieser gebündelten** `jre/bin/java.exe`, aktive Profile und eingehende UDP-/Alle-Protokolle-Regeln für diese Anwendung sowie relevante portweite/verwaltete Regeln. Der Starthelfer prüft nur aktive Profile und anwendungsbezogene Freigaben; er ist keine vollständige Firewallanalyse. Keine pauschale Abschirmungszusage aus einer Listenerliste ableiten.

## 2 Gezielte Abhilfe

Im Praxistest genügte es, eine bereits vorhandene eingehende UDP-Freigabe genau für diese lokale Java-Datei zu deaktivieren; die aktiven Profile blockierten eingehend standardmässig. Das ist eine bedingte Lösung, keine allgemeine Anweisung, alle Java- oder Firewallregeln zu ändern.

Der Agent zeigt die tatsächlich betroffene Regel mit eindeutiger ID, Anwendungspfad, Profilen und vorherigem Zustand. Nur nach dafür erteilter Zustimmung deaktivieren; bei nötigen Administratorrechten den konkreten geprüften Befehl für die Person bereitstellen. Gruppenrichtlinien respektieren. Änderung im gerätelokalen Register als `setting` mit vorherigem Zustand und Wiederherstellungsweg festhalten, auch wenn der Mensch den Befehl ausführt. Keine automatischen Firewallmutationen im Profilskript.

Danach nativen Start, lokale Kommunikation, Stopp und Wiederanlauf prüfen. Falls Netzabschirmung nachzuweisen ist, gezielter Gegentest von einem zweiten Gerät plus passender Firewallnachweis; im ursprünglichen Praxistest war dieser Gegentest noch offen. Eine Firewall-Abhilfe ist nicht dasselbe wie tatsächliche UDP-Loopback-Bindung. Bei nicht erfüllbaren Vorgaben Entscheidung klären statt Docker still einzusetzen.

## 3 Später bereinigen

Beim Aufräumen aktuelle Regel und protokollierten Zustand vergleichen. Nicht blind eine UDP-Freigabe wieder aktivieren. Projekt-exklusive selbst angelegte Regeln gegebenenfalls gezielt entfernen; bei fremden oder inzwischen geänderten Regeln auslassen und erläutern. Gemeinsam genutzte Laufzeiten und globale Firewalleinstellungen bleiben unberührt.
