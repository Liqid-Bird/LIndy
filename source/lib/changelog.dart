import 'package:flutter/material.dart' hide Text;
import 'package:shared_preferences/shared_preferences.dart';

import 'native.dart';
import 'ui/ui.dart';
import 'version.dart';
import 'i18n.dart';

// ===================================================================
//  Changelog in der App: "Was ist neu" nach jedem Update
// ===================================================================

class ChangeEntry {
  final String version;
  final int build;
  final String title;
  final List<String> items;
  const ChangeEntry(this.version, this.build, this.title, this.items);
}

/// Neueste Version zuerst. Bei jeder neuen ZIP oben ergaenzen (gleiche Punkte wie CHANGELOG.txt).
const kChangelog = <ChangeEntry>[
  ChangeEntry('4.3.0', 430, 'Englisch, Tabs & Statistik', [
    'LIndy auf Englisch: Sprache oben auf Heute (Weltkugel) oder unter Einstellungen wählen – die App wechselt sofort',
    'Tabs anpassen: Reihenfolge ändern, Tabs verstecken oder nur zeigen, solange ein anderer Tab offen ist',
    'Pausen-Countdown auf Heute wieder da – einschaltbar unter Einstellungen, antippen öffnet das Vollbild',
    'Meine IndY-Statistik im Profil: Torten nach Typ und Fach (antippen hebt ein Stück hervor), Tabelle mit Suche und Sortieren, Schülerbericht als PDF',
    'LUntis heißt jetzt überall Untis',
  ]),
  ChangeEntry('4.2.5', 425, 'Sync mit LIndy Web', [
    'Noten, eigene Aufgaben, erledigte Hausübungen und die Stamm-Woche sind jetzt in der App und in LIndy Web gleich – verschlüsselt am Schulserver, pro IndY-Konto',
    'Beim ersten Abgleich wird nichts überschrieben: App und Web werden zusammengeführt. Danach gewinnt der neueste Stand',
    'Einstellungen → Sync mit LIndy Web: Stand ansehen, jetzt abgleichen oder ausschalten',
  ]),
  ChangeEntry('4.2.4', 424, 'Übersicht bei Indy', [
    'Die Übersicht sitzt jetzt neben Indy und erscheint in der Tab-Leiste nur, wenn du Indy öffnest – die Leiste ist sonst aufgeräumter',
  ]),
  ChangeEntry('4.2.3', 423, 'Schont den Akku', [
    'Ruhezustand: Liegt das Handy 20 Sekunden unberührt, halten Schnee, Licht und Profil-Effekte an – dann zeichnet LIndy kein einziges Bild mehr. Bei der nächsten Berührung geht es nahtlos weiter',
  ]),
  ChangeEntry('4.2.2', 422, 'Untis beim Eintragen', [
    'Beim neuen Eintrag oben rechts Untis öffnen: zeigt gleich die Woche und den Tag des Eintrags, zurück geht es genau dorthin, wo du warst',
    'Was du schon eingestellt hast, bleibt erhalten, auch wenn du den Eintrag verlässt – beim nächsten Öffnen für denselben Tag ist es wieder da',
  ]),
  ChangeEntry('4.2.1', 421, 'Ohne E-Mail', ['Der E-Mail-Tab ist vorerst ausgeblendet']),
  ChangeEntry('4.2.0', 420, 'Echtes Glas am Homescreen', [
    'Mit Root: LIndy-Widgets bekommen auf dem Homescreen echtes, live verschwimmendes Glas. Dafür LIndy in LSPosed/Vector als Modul aktivieren (Bereich: Pixel Launcher). Ohne Root ändert sich nichts',
  ]),
  ChangeEntry('4.1.6', 416, 'Kürzere Teilen-Links', [
    'Teilen-Links sind 40–60 % kürzer, der QR-Code dadurch gröber und schneller gescannt. Ältere Links funktionieren weiter',
  ]),
  ChangeEntry('4.1.5', 415, 'Flüssiger', [
    'LiquidOS: das Licht im Hintergrund weckt die App nicht mehr bei jedem Bild – gleiches Licht, deutlich weniger Arbeit für Grafikchip und Akku',
    'Die weiche Unschärfe oben wird nur noch gerechnet, wenn wirklich Inhalt darunter liegt',
    'Schneehaufen auf den Karten werden schneller gezeichnet',
  ]),
  ChangeEntry('4.1.4', 414, 'Updates & ohne Umfrage', [
    'Update-Suche robuster: findet die neueste Version auch, wenn GitHub kein „neuestes Release“ meldet, und sagt klar, wenn das Repository nicht erreichbar ist',
    'Die Umfrage ist raus – danke an alle, die mitgemacht haben',
  ]),
  ChangeEntry('4.1.3', 413, 'Schnee überall', [
    'Wetter-Effekte funktionieren jetzt wirklich in LiquidOS, OG, One UI, HyperOS und Nothing – vorher blieben sie dort aus. Auch „Jahreszeit im Hintergrund“ wirkt jetzt',
    'Schnee in den System-Designs dezenter: feine, kleine Flocken und nur zwei, drei kleine Schneehaufen auf den Karten statt einer ganzen Schneedecke (bei Nothing aus Pixeln)',
  ]),
  ChangeEntry('4.1.2', 412, 'Wetter-Abfrage', [
    'Wetter: beim ersten Start fragt LIndy einmal, ob du es nach Jahreszeit, nach echtem Wetter oder gar nicht willst – ein Schalter für alle Designs. „Jahreszeit im Hintergrund“ (LiquidOS, One UI, HyperOS, Nothing) tönt nur den Hintergrund',
  ]),
  ChangeEntry('4.1.1', 411, 'Feinschliff', [
    'Bewegungsunschärfe beim Tab-Wechsel viel dezenter und nur noch waagrecht in Wischrichtung; abschaltbar unter Einstellungen → Bewegung',
    'Tab-Leiste: das Leuchten beim Antippen bleibt in der Leiste – kein heller Kasten mehr darüber',
  ]),
  ChangeEntry('4.1.0', 410, 'Wetter & weiche Kante', [
    'Wetter-Effekte jetzt auch in LiquidOS, One UI, HyperOS und Nothing (Einstellungen → Bewegung, zum Einschalten): dezente Schneeflocken und kleine Schneehaufen auf den Karten, bei Nothing aus Pixeln',
    'Wetter nach Jahreszeit oder nach echtem Wetter am Standort: dann gibt es auch Regen und Nebel, und Schnee nur, wenn es wirklich schneit',
    'Progressive Unschärfe oben: was unter die Statusleiste scrollt, verschwimmt nach oben hin immer stärker (nicht im Performance-Modus)',
  ]),
  ChangeEntry('4.0.0', 400, 'Das große Update', [
    'Heute: Jetzt-Karte und Tagesablauf sind ein Strang – Zeitleiste mit Jetzt-Linie, die laufende Stunde füllt sich, Bereiche ordnen sich nach Tageszeit (abends zuerst Aufgaben). Der Countdown der Stunde ist weg',
    'Fachfarben wie in WebUntis (graue Fächer bekommen eigene Farben), überall im Plan und im Tagesablauf',
    'Ferienmodus: in den Ferien zeigt Heute die Tage bis zum Schulstart statt Schulkram (abschaltbar)',
    'Noten: Verlaufs-Diagramm pro Fach mit Trendpfeil, Noten-Erfolge im Profil, Zeugnis-Rückblick zum Semesterende und optional per Fingerabdruck gesperrt',
    'Untis: Lehrer finden – alle Lehrer der Schule (falls freigegeben), wo sie gerade sind und ihr ganzer Plan',
    'E-Mail: Anhänge-Ablage – alle PDFs, Bilder und Dokumente aus deinen Mails an einem Ort',
    'LIndy weitergeben: QR-Code oben rechts in Heute führt direkt zu den Releases',
    'Erscheinungsbild „Sonne“: hell ab Sonnenaufgang, dunkel ab Sonnenuntergang',
    'Auto schonen: im Energiesparmodus des Handys läuft LIndy automatisch wie Performance',
    'Widgets: eigenes Design (Farbe, Deckkraft, Ecken, Glanz, Kante) oder eines der sechs Designs, z. B. Nothing – mit Squircle-Ecken',
    'Animationen überarbeitet: Bewegungsunschärfe beim Tab-Wechsel, Zurück-Geste mit Vorschau, Pull-to-Refresh als Glastropfen, hüpfende Tab-Symbole, ruhigeres Einblenden der Kästen, Schnee fällt beim Scrollen weiter',
    'Freitag nach der letzten Stunde: kleiner Wochenend-Moment mit Konfetti und Vibration',
  ]),
  ChangeEntry('3.8.0', 380, 'Noten-Rechner & neuer Heute-Tab', [
    'Neu: Noten-Rechner – Fächer anlegen (Vorschläge aus dem Stundenplan), Noten 1–5 mit Zwischennoten eintragen, gewichteter Schnitt (Schularbeiten einfach, doppelt oder dreifach)',
    'Ziel-Schnitt pro Fach: LIndy sagt dir, welche Note du bei der nächsten Schularbeit mindestens brauchst',
    'Heute-Tab übersichtlicher: jeder Bereich ist ein eigener Kasten mit Symbol und großer Überschrift – gut lesbar auf jedem Hintergrund',
  ]),
  ChangeEntry('3.7.9', 379, 'Squircle-Ecken', [
    'Alle Karten, Knöpfe, Felder, Bilder und Rahmen haben jetzt kontinuierliche Squircle-Ecken wie bei Apple statt Kreisbögen – die Rundung setzt weich ein statt abrupt',
    'Konzentrische Ecken: In Standard und LiquidOS iOS sind die Fenster von unten runder, passend zu den Kapsel-Knöpfen; in One UI, HyperOS und Nothing passen sich die Knöpfe der Fensterecke an',
  ]),
  ChangeEntry('3.7.8', 378, 'Eigene Schrift', [
    'Einstellungen → Schrift: eigene Schriftdatei (.ttf/.otf) installieren – gilt für die ganze App, in jedem Design',
  ]),
  ChangeEntry('3.7.7', 377, 'Über uns', [
    'Neu im Über-uns-Tab: Maleana – Ideen, Features, Logo und QR-Code-Poster, mit GitHub und Instagram',
  ]),
  ChangeEntry('3.7.6', 376, 'Flüssigeres Liquid Glass', [
    'Quality und Ausgewogen: Die Glaskarten einer Seite teilen sich jetzt eine Hintergrund-Aufnahme, statt dass jede Karte pro Bild den ganzen Bildschirm kopiert – Scrollen und Seitenwechsel laufen deutlich flüssiger, das Glas sieht gleich aus',
    'Tab-Leiste und Lupe lesen den Hintergrund nur noch einmal und nur so groß wie die Leiste',
    'Android 15+: Beim Scrollen bleibt die hohe Bildrate (120 Hz) erhalten, statt mitten im Wischen abzusinken',
    'Tagesfenster: „NFC empfangen“ steht jetzt direkt unter der Schnellaktion',
    'Der Affen³-Modus heißt jetzt Performance-Modus',
  ]),
  ChangeEntry('3.7.5', 375, 'Liquid Glass ohne schwarzes Aufblitzen', [
    'Standard und OG: Glasflächen werden beim Tab-Wechsel und beim Öffnen von Seiten nicht mehr kurz schwarz – sie blenden als Milchglas ein und werden danach weich zu Liquid Glass',
  ]),
  ChangeEntry('3.7.4', 374, 'Tab-Leiste folgt dem Finger', [
    'In jedem Design: über die Tab-Leiste streichen – die Auswahl wandert mit dem Finger mit, Loslassen wechselt den Tab',
  ]),
  ChangeEntry('3.7.3', 373, 'Empfangen direkt beim Tag', [
    'Noch nichts eingetragen? Beim Tag auf „Heute“ gibt es jetzt gleich „Empfangen“ (NFC oder QR) neben „Eintragen“',
    'Auch im Tagesfenster im Kalender: „Von Freund empfangen“',
  ]),
  ChangeEntry('3.7.2', 372, 'Teilen per NFC, Links direkt in die App', [
    'Neu: Teilen per NFC – einer tippt beim Teilen auf „Per NFC“, der andere auf „Heute“ → „Empfangen“, Handys aneinander, fertig',
    'Teilen-Links öffnen LIndy jetzt direkt, ohne Umweg über die Webseite',
    'Empfangen mit Animation: Wellen beim Warten, Haken pro eingetragener Stunde',
  ]),
  ChangeEntry('3.7.1', 371, 'Ganze Tage teilen', [
    'Teilen nimmt jetzt alle IndY-Stunden des Tages mit (z. B. 3. und 4. Stunde) – einzelne lassen sich abwählen',
    'Wer den Link öffnet oder den QR-Code scannt, wird sofort automatisch eingetragen und sieht pro Stunde, ob es geklappt hat',
  ]),
  ChangeEntry('3.7.0', 370, 'Tests verschwinden nach der Stunde', [
    'Tests und Schularbeiten verschwinden vom Heute-Tab, sobald ihre Stunde vorbei ist',
  ]),
  ChangeEntry('3.6.6', 366, 'Einträge teilen, Profilbild-Ausschnitt, neuer Heute-Tab', [
    'IndY-Einträge teilen: Teilen-Knopf am Eintrag – per Link (WhatsApp & Co.) oder QR-Code. Dein Freund öffnet den Link oder scannt den Code, alles ist schon ausgefüllt, ein Tipp auf „Eintragen“ genügt',
    'LIndy prüft vorher, ob der Termin noch buchbar ist, ob es das Angebot bei ihm gibt und ob noch Platz ist – sonst gibt es den Platz-frei-Wecker',
    'Profilbild: Nach dem Auswählen legst du den runden Ausschnitt selbst fest (verschieben, zoomen). Später geht „Ausschnitt ändern“',
    'Heute-Tab neu geordnet und luftiger: zuerst die nächste Stunde, dann Änderungen und deine IndY-Stunden von heute und dem nächsten IndY-Tag, danach die Aufgaben',
    'Ferien als schmale Leiste in deiner Farbe ganz oben über dem Countdown – antippen zeigt die Daten',
    'E-Mail: Bis die Schule LIndy für eure Schul-Mails freigibt, zeigt der Tab „Noch nicht freigegeben“ – spätestens ab nächster Woche geht es los',
  ]),
  ChangeEntry('3.6.5', 365, 'E-Mail statt Web', [
    'Neuer E-Mail-Tab: Melde dich mit deinem Google-Konto an und lies deine Gmail-Mails direkt in LIndy – ohne Browser',
    'Posteingang nach Tagen sortiert, Ungelesene markiert, Mails mit antippbaren Links und Anhängen, „In Gmail öffnen“',
    'Nur Lesezugriff: LIndy kann keine Mails senden, ändern oder löschen. Abmelden in den Einstellungen',
    'Der Web-Tab ist entfernt – die App ist dadurch auch kleiner',
  ]),
  ChangeEntry('3.6.4', 364, 'Übersicht ist zurück', [
    'Der Übersicht-Tab ist wieder da: die Stundenliste mit allen IndY-Angeboten, filterbar nach Kürzel, Tag, Stunde und Raum',
    'Wer ihn nicht braucht, schaltet ihn in den Einstellungen aus – Angebote gibt es weiter auch im Indy-Tab',
  ]),
  ChangeEntry('3.6.3', 363, 'Hintergründe wie die Marken, Licht im Glas', [
    'Fehler behoben: In Fenstern wie der Lehrerauswahl oder dem Changelog war die Schrift kaputt',
    'Alle Hintergründe neu – diesmal nach den echten Bildern von Apple, Xiaomi, Samsung und Nothing gestaltet (eigene Motive, keine Kopien)',
    'LiquidOS: Licht wandert langsam durch den Hintergrund und scheint durch das Glas der Leiste und der Fenster',
    'Jahreszeiten: Die Hintergründe passen Licht und Farbe dezent an Winter, Frühling, Sommer und Herbst an – bei Nothing mit einem feinen Pixelfeld',
  ]),
  ChangeEntry('3.6.2', 362, 'Hintergründe mit Glow, gläserne Menüs', [
    'Neue Hintergründe für LiquidOS, One UI, HyperOS und Nothing – näher an den aktuellen Bildern der Marken, mit leuchtenden Kanten, Glasschalen, Lichtbändern und LED-Punkten',
    'Hintergründe füllen jetzt immer den ganzen Bildschirm, auch in LiquidOS. In den Einstellungen liegen sie weich gezeichnet hinter den Karten',
    'Menüs und Fenster sind in jedem Design anders gläsern: LiquidOS lässt sie aus dem getippten Knopf wachsen, HyperOS zeichnet den Hintergrund weich, One UI schiebt eine Milchscheibe herein, Nothing nutzt eine leichte Mattscheibe',
    'Glas leuchtet beim Antippen ein wenig von selbst – nur dort, wo es passt: Knöpfe, Menüs, Tab-Leisten. Jedes Design leuchtet anders (bei Nothing gehen kleine LED-Punkte an)',
    'Fenster lassen sich in den System-Designs nach unten wegziehen',
    'Wenn der IndY-Server der Schule ein Problem hat (z. B. abgelaufenes Zertifikat), sagt LIndy jetzt genau das – statt nur „Keine Verbindung“',
  ]),
  ChangeEntry('3.6.1', 361, 'LiquidOS neu, Glas im Standard-Design', [
    'LiquidOS komplett neu gestaltet: Schrift Inter (sieht aus wie Apples SF Pro), große Titel in Inter Display, Laufweite wie bei Apple',
    'LiquidOS: Der Hintergrund leuchtet jetzt nur oben hinter dem Titel und läuft nach unten aus, darauf liegen ruhige, deckende Karten – wie in Fitness oder Health',
    'LiquidOS: Die Tab-Leiste ist jetzt ein abgerundetes Quadrat aus echtem Liquid Glass, Auswahl und Lupe passen sich der Form an',
    'Standard-Design: Die Tab-Leiste ist jetzt echtes Liquid Glass mit Glas-Lupe beim Antippen und Ziehen, in jedem Glas-Modus',
    'Die Suche ist raus: kein Suchknopf, kein Such-Tab, keine Suchzeile mehr (auch nicht im Schnellzugriff-Widget)',
    'Hintergrundmusik gibt es jetzt in jedem Design (einmal fragen, wer schon Nein gesagt hat, behält Aus)',
  ]),
  ChangeEntry('3.6.0', 360, 'Vier Designs neu gedacht', [
    'LiquidOS, One UI, HyperOS und Nothing neu gestaltet nach den aktuellen Designsprachen (iOS 27, One UI 9, HyperOS 4, Nothing OS 5). Alle können dasselbe, aber jedes geht anders mit Licht um',
    'LiquidOS: Glas mit dunklerem Rand und helleren Glanzlichtern wie in iOS 27, Schalter und Regler mit Kapsel-Knopf, neue Hintergründe aus gefalteten Glasflächen (Vitra, Gletscher, Dämmerung, Himmel, Halo, Silber)',
    'One UI: deckende Karten, Milchglas nur auf der schwebenden Leiste, graue Auswahl statt Farbe, Samsung-Dialoge mit Textknöpfen, gleitende Seitenwechsel ohne Nachfedern, Satinband- und Glaskern-Hintergründe',
    'HyperOS: Soft Light Glass, das den Farbton des Hintergrunds annimmt und unter dem Finger leuchtet. Über die Leiste ziehen zieht eine Lichtspur. Der Countdown ist eine schwarze Insel, Regler sind mit Licht gefüllt. Hintergründe mit Glanzkugeln und Lichtbändern',
    'Nothing: flache Leiste mit Haarlinie und einem roten Punkt, Geist-Schrift wie in Nothing OS 5, Punktring im Profil, Rot nur noch für das, was gerade läuft. Hintergründe aus Punkten (u. a. ein Stundenplan aus Punkten)',
    'Alle Hintergründe werden jetzt in der App gezeichnet statt als Bilder mitgeliefert: gestochen scharf auf jedem Display und 2 MB kleiner',
    'Kleiner und schlanker: Video-Bibliothek ersetzt durch den Android-Player, Widget-Vorschauen verlustfrei komprimiert, App-Code kompakter gebaut',
  ]),
  ChangeEntry('3.5.7', 357, 'Umfrage, Runde 2', [
    'Die Umfrage kommt noch einmal – bitte diesmal ernst antworten: Claude setzt um, was ihr schreibt, auch Blödsinn',
  ]),
  ChangeEntry('3.5.6', 356, 'Umfrage repariert', [
    'Umfrage-Antworten kommen jetzt an. Schon abgeschickte Antworten werden automatisch nachgesendet',
  ]),
  ChangeEntry('3.5.5', 355, 'Deine Meinung zählt', [
    'Einmalige kurze Umfrage: Was würdest du an LIndy ändern, was weglassen, was fehlt? Die Antworten gehen anonym an den Entwickler',
    'Hintergrundmusik auf eine Minute gekürzt, läuft in Schleife',
    'Noch etwas kleiner: App-Symbol, ein Hintergrund und Schriften weiter verkleinert',
  ]),
  ChangeEntry('3.5.4', 354, 'Schlanker', [
    'LIndy ist deutlich kleiner: Hintergründe, Schriften, Musik und App-Symbol komprimiert, der QR-Scanner lädt seine Erkennung über Google Play',
    'Standard-Design ruhiger: nur noch die Saison-Effekte (Schnee im Dezember). Animierter Hintergrund und Profil-Effekte wie Regen, Sterne und Konfetti sind raus',
    'Hintergrundmusik halb so lang und läuft in Schleife',
  ]),
  ChangeEntry('3.5.3', 353, 'Sechs Hintergründe pro Design', [
    'Jedes Design hat jetzt sechs eigene Hintergründe (hell und dunkel), angelehnt an die vorinstallierten Hintergründe von iPhone, Galaxy, Xiaomi und Nothing aus 2026',
    'Nothing: echte Leiste – weiße Kapsel mit schwarzen Kreisen, der aktive Tab rot',
    'Mehr Unterschiede: Scrollen (iOS/HyperOS federn, One UI/Nothing dehnen wie Android), Tab-Wechsel-Animation, Filter-Chips, Abhak-Kästchen und Vibration je Design',
  ]),
  ChangeEntry('3.5.2', 352, 'Eigenes Profil je Design, HyperOS bunter', [
    'Der Profil-Tab sieht in jedem Design anders aus: Apple-ID-Seite (LiquidOS), Samsung-Konto mit Health-Kacheln (One UI), bunte Kopfkarte mit Kontrollzentrum-Kacheln (HyperOS), Widget-Brett aus Kreis, Pillen und Punktschrift (Nothing)',
    'HyperOS: echtes Milchglas mit Weichzeichner und bunte Hintergründe (Seide, Bögen)',
    'Tabs lassen sich jetzt auch im Web-Tab per Wischen wechseln',
    'Behoben: Im Web-Tab war man nach dem Schließen der App manchmal abgemeldet',
  ]),
  ChangeEntry('3.5.1', 351, 'Neue Looks für One UI, Nothing und HyperOS', [
    'One UI, Nothing und HyperOS neu gestaltet, jedes als eigene Welt: eigene Schrift (SamsungOne, Ndot, MiSans), eigene Hintergründe und eigene Knöpfe',
    'One UI: Milchglas-Karten wie im Quick Panel über bunten Verläufen (Regenbogen, Flieder), weiße runde Knöpfe und eine Leiste mit dunkler Auswahl',
    'Nothing: Punktmatrix-Schrift, geriffelte Hintergründe (Rillen, Rot), schwarze Kreise statt Leiste und ein roter Countdown',
    'HyperOS: milchiges Glas über Seide- und Salbei-Hintergründen, MiSans überall und eine Countdown-Anzeige wie die Regler im Kontrollzentrum',
    'Profil-Editor und verspielte Effekte gibt es nur im Standard-Design',
  ]),
  ChangeEntry('3.5.0', 350, 'LIndy 3.5: Sechs Designs, LiquidOS, Heute & Suche', [
    'Drei neue Designs unter „Mehr Designs“: One UI (Samsung), Nothing und HyperOS (Xiaomi). Jedes ist eine eigene Welt mit eigenen Farben, Formen, Schaltern, Leisten und Knopf-Plätzen',
    'One UI: großer Titel oben, alles zum Tippen weiter unten, schwebende Pille als Leiste. Nothing: Schwarz-Weiß, Punktmatrix-Titel und -Countdown, Rot nur für das, was gerade läuft. HyperOS: großer Titel links, Suchfeld darunter, Glas-Leiste mit Symbolen',
    'Die Suche gibt es jetzt in jedem Design: neben der Leiste (Standard, OG, LiquidOS), als Such-Tab (Affen³) oder oben in der Kopfzeile (One UI, Nothing, HyperOS)',
    'Behoben: Auf manchen Handys liefen Texte ineinander, weil LIndy die System-Schriftgröße übernommen hat. Die Schrift ist jetzt wieder fest',
    'Neues Design „LiquidOS“ im Stil von iOS 26: schwebende Tab-Leiste aus echtem Liquid Glass mit rundem Suchknopf daneben; beim Antippen oder Ziehen gleitet eine Glas-Lupe mit Regenbogen-Rand über die Tabs',
    'Alles läuft über Federn wie bei Apple: Bewegungen übernehmen den Schwung deines Fingers und rasten weich ein',
    'Karten wie in iOS 26: halbdurchsichtig über dem Hintergrund, runde Apple-Ecken, klare Überschriften, Countdown mit Ring und feinere Vibration; Emojis sind in LiquidOS raus',
    'Neue Hintergründe aus gefaltetem Glas (Himmel, Abend, Halo – hell und dunkel) oder schlichtes Grau',
    'Im Affen³-Modus zeigt LiquidOS den klassischen Apple-Look ohne Liquid Glass, Ausgewogen und Quality haben echtes Glas',
    'Design-Umschalter: LiquidOS, Standard (alle Effekte und Regler) oder OG Lindy. Deine bisherigen Einstellungen bleiben gespeichert',
    '„Heute“ ersetzt den Start-Tab: nur, was heute zählt, als ruhige Liste. Erledigtes ist ausgeblendet, und wenn nichts mehr offen ist: Alles erledigt',
    'Universal-Suche über den runden Knopf neben der Tab-Leiste: findet Lehrer, Räume, Fächer, Tests, Hausübungen, Ferien, IndY-Angebote, Einstellungen und Aktionen wie „Pause“ oder „eintragen“',
    'Offline zuerst: Heute und Untis zeigen sofort den letzten Stand und laden leise nach – statt Fehlern steht „Stand 07:42“ da',
    'Interaktive Widgets: Schnellzugriff mit eigenen Knöpfen für Suche und Pausen-Uhr; bei „Nächste Stunde“ öffnet der Countdown die Pausen-Uhr im Vollbild',
    'Neue Anmeldung, Einführung beim ersten Start und echtes Schwarz für OLED',
    'Neues App-Icon (vorübergehend)',
    'Behoben: Die Widgets „Tagesübersicht“ und „Nächste Stunde“ öffneten beim Antippen denselben Tab',
  ]),
  ChangeEntry('2.7.0', 270, 'Ferien-Countdown, Serie & neues Widget', [
    'Neues Widget „Nächste Stunde“: Fach, Raum und Countdown bis zur nächsten Stunde bzw. bis Stundenende – zählt selbst herunter',
    'Ferien-Countdown im Start-Tab: wie viele Tage bis zu den nächsten Ferien (bzw. wie viele Ferientage noch übrig sind)',
    'Profil: 🔥 Serie – wie viele Wochen in Folge alle IndY-Stunden abgezeichnet waren',
    'Start-Animation ruhiger und schneller im Apple-Stil: Logo erscheint, die App öffnet sich daraus – ohne Ladebalken',
  ]),
  ChangeEntry('2.6.3', 263, 'Startet wieder zuverlässig', [
    'Behoben: Nach 2.6.2 lud die App nicht mehr – riskante Änderungen am Laden von IndY- und WebUntis-Daten sind zurückgenommen',
    'Start abgesichert: Glas-Vorbereitung und Systemfarbe können den Start nicht mehr blockieren, die Start-Animation endet spätestens nach 4 Sekunden',
  ]),
  ChangeEntry('2.6.2', 262, 'Schneller', [
    'Wischen und Tab-Wechsel flüssiger: jeder Tab hat eine eigene Zeichenebene und wird beim Verschieben nicht neu gezeichnet',
    'Weniger Akku: im Hintergrund keine Timer-Abrufe mehr',
    'Kleinere APK und schnellere Builds',
  ]),
  ChangeEntry('2.6.1', 261, 'Web-Tab einfacher', [
    'Web-Tab: Desktop-Ansicht ist jetzt standardmäßig an, damit alle Seiten laden',
    'Adresse ändern geht direkt: oben auf den Seitennamen oder den Stift tippen, neue Adresse eingeben, fertig',
    'Neu: „Diese Seite als Start“ übernimmt die gerade offene Seite als Startadresse',
  ]),
  ChangeEntry('2.6.0', 260, 'Neuer Web-Tab', [
    'Neuer Tab „Web“: eigene Website direkt in LIndy, z. B. Moodle, Teams oder die Schul-Homepage – bleibt beim Tab-Wechsel geladen, Anmeldungen bleiben gespeichert',
    'Zurück-Taste geht im Web-Tab erst eine Seite zurück; Datei-Upload (z. B. Moodle-Abgaben) funktioniert, PDFs und Dateien öffnen sich in der passenden App',
    'Menü (•••): Startseite, im Browser öffnen, Desktop-Ansicht (für Teams), Adresse ändern, abmelden',
    'In den Einstellungen unter dem Start-Tab: Web-Tab ein/aus (Standard: an), Name in der Tab-Leiste und Adresse',
  ]),
  ChangeEntry('2.5.8', 258, 'Wischen zwischen Tabs', [
    'Tabs wechseln per Wischen nach links oder rechts – die Seite folgt dem Finger, der nächste Tab schiebt sich daneben herein',
    'In Untis und im Indy-Kalender wechselt Wischen dort weiter Woche bzw. Monat (darüber und darunter wechselt es den Tab)',
    'Abschaltbar unter Einstellungen → Liquid Glass → Bewegung',
  ]),
  ChangeEntry('2.5.7', 257, 'Pausen-Countdown überall', [
    'Pausen-Countdown im Vollbild: auf das Symbol oben rechts in der Karte tippen – riesige Ziffern, Bildschirm bleibt an, auch quer',
    'Neu unter Einstellungen → Benachrichtigungen: Pausen-Countdown als dauerhafte Benachrichtigung (Standard: aus)',
    'Samsung Now Bar / Live-Update (Android 16, One UI 8): Countdown im Status-Chip und am Sperrbildschirm (Standard: aus)',
  ]),
  ChangeEntry('2.5.6', 256, 'Über uns mit Logos', [
    'Über uns: echte Logos für GitHub und Steam an den Links, Claude mit eigenem Logo',
  ]),
  ChangeEntry('2.5.5', 255, 'NEUES SECRET VIDEO!!!!', [
    'NEUES SECRET VIDEO!!!! 🤫 Viel Spaß beim Suchen',
    'Neu im Start-Tab: „Über uns“ mit Liquid-Bird (Entwickler, mit GitHub und Steam) und Claude',
  ]),
  ChangeEntry('2.5.4', 254, 'Ohne Übersicht-Tab', [
    'Der Übersicht-Tab ist weg: Start, Untis, Indy und Profil reichen. Eintragen und Angebote gibt es im Indy-Tab',
    'Widgets und Benachrichtigungen, die zur Übersicht geführt haben (z. B. „Platz frei“), öffnen jetzt den Indy-Tab',
  ]),
  ChangeEntry('2.5.3', 253, 'Profil-Look für die ganze App', [
    'Profil-Vorlagen können jetzt für die ganze App gelten: Schalter „Für die ganze App“ bei den Vorlagen und im Profil-Hintergrund (Hintergrund und Bildschirm-Effekt überall)',
    'Profil-Effekte bleiben geladen: alle Tabs zeichnen sich unter der Start-Animation einmal vor, der scharfe Hintergrund fürs Profil wird im Hintergrund mitgerechnet',
    'Effekte bleiben nicht mehr hängen, wenn man mitten im Scrollen den Tab wechselt',
  ]),
  ChangeEntry('2.5.2', 252, 'Schnee, neue Start-Animation & pünktliche Pushs', [
    'Untis: Ferien und Feiertage werden jetzt sicher angezeigt (z. B. Mariä Empfängnis), auch wenn WebUntis keine liefert: eingebauter Kalender für Niederösterreich',
    'Untis: nur noch die Stunde mit dem Test ist gelb markiert, nicht der ganze Tag',
    'Neue Start-Animation wie bei Apple: Logo wird scharf, dünner Ladebalken, dann öffnet sich die App aus dem Logo – mit deinem eigenen Logo',
    'Im Dezember liegt Schnee auf den Glasplatten (Ausgewogen und Quality), im Affen³-Modus fällt sparsamer Schnee',
    'Profil-Vorlagen: neuer Tab „Affen³“ mit sparsamen Looks und Schnee, Regen, Sternen oder Konfetti über dem Bildschirm',
    'Neu im Profil-Hintergrund: Effekt über den Bildschirm für jedes Profil',
    'Update-Prüfung alle 10–15 Minuten, damit Push-Nachrichten wirklich ankommen; Hinweis, wenn die Akku-Optimierung bremst',
    'Vom KV entschuldigte oder abgezeichnete Tage zählen nicht mehr als „noch nicht abgezeichnet“',
  ]),
  ChangeEntry('2.5.1', 251, 'Ferien & Feiertage', [
    'Untis: Ferien, Feiertage und schulfreie Tage sind ganz in der Untis-Farbe gefärbt, mit Namen (z. B. Weihnachtsferien)',
    'Mehrere Ferientage hintereinander werden zu einer Fläche, in der Tagesansicht gibt es eine große Karte',
  ]),
  ChangeEntry('2.5.0', 250, 'Tagesübersicht & Start-Animation', [
    'Morgens eine Push-Nachricht mit deinem Tag: Tests, Schularbeiten, fällige Hausübungen, Vertretungen, Entfall, Raumänderungen, IndY und wann es losgeht',
    'Uhrzeit und Ein/Aus unter Einstellungen → Mitteilungen → Tagesübersicht (an freien Tagen kommt nichts)',
    'Neue Start-Animation im Apple-Stil, nur beim frischen Start (abschaltbar unter Liquid Glass → Bewegung)',
    'Untis: Tage mit Test oder Schularbeit sind farbig umrandet, mit Kürzel unter dem Datum und einer Karte in der Tagesansicht',
  ]),
  ChangeEntry('2.4.6', 246, 'Affen³ & Challenges', [
    'Der Performance-Modus heißt jetzt Affen³-Modus',
    'Wochen-Challenges enden am Freitag (am Wochenende kann man sich nicht eintragen)',
    'Challenges, die man nur durch Vergessen nicht schafft (Stundenanzahl, Frühaufsteher, Doppelpack, Abzeichnen), sind raus; neu: neues Fach, 2 oder 3 Lehrer, 3 Fächer',
    'Tage, die der KV abgezeichnet hat (Code 6), zeigen nicht mehr „nicht entschuldigt“',
    'Untis: kein durchsichtiges Feld mehr unter der letzten Stunde des heutigen Tages',
  ]),
  ChangeEntry('2.4.5', 245, 'Schneller & Wrapped zum Schulschluss', [
    'Deutlich flüssiger, vor allem auf Handys mit 120 bis 165 Hz (z. B. Snapdragon 8 Elite Gen 5): Effekte wecken die App nur noch, wenn wirklich gezeichnet wird',
    'Untis lief im Hintergrund dauernd mit voller Bildrate (unsichtbarer Ladebalken), das ist behoben',
    'Bildrate: Hersteller-Handys bleiben nicht mehr bei 60 Hz hängen; „Automatisch“ im Quality-Modus = gleichmäßige 120 Hz',
    'IndY Wrapped gibt es jetzt nur zum Schulschluss: ab dem letzten Schultag in Niederösterreich bis Ende August, mit Hinweis und Push-Nachricht',
    'Start-Tab: IndY-Stunden werden nicht mehr als Freistunde angezeigt',
  ]),
  ChangeEntry('2.4.4', 244, 'Untis-Glas einstellbar', [
    'Einstellungen → Liquid Glass → Untis-Plan: Glas hinter dem Wochenplan selbst einstellen, mit Vorschau',
    'Stile Milchglas, Klarglas, Deckend und Aus, dazu Regler für Weichzeichnen und Milchigkeit',
    'Einstellungen aufgeräumt: Sichern, Wiederherstellen und PDF stecken jetzt in „Daten & Export“',
    'Musik ist zu „Aussehen“ gewandert, „Animierter Hintergrund“ zu den Bildern',
  ]),
  ChangeEntry('2.4.3', 243, 'Milchglas', [
    'Untis: Der Wochenplan liegt jetzt auf weichgezeichnetem Milchglas, das beim Blättern stehen bleibt',
  ]),
  ChangeEntry('2.4.2', 242, 'Gruppen in einem Balken', [
    'Untis: Hat ein Fach zur selben Zeit zwei Gruppen (z. B. COPR), gibt es nur noch einen Balken statt zwei nebeneinander',
    'Lehrer und Räume beider Gruppen stehen zusammen in der Stunde, Änderungen bei einer Gruppe werden grün markiert',
  ]),
  ChangeEntry('2.4.1', 241, 'Feinschliff', [
    'Untis: Stunden, die heute schon vorbei sind, werden grau wie vergangene Tage',
    'Tab-Leiste: die Auswahl ist jetzt ein runder Kreis, egal wie viele Tabs',
    'Start-Tab lässt sich in den Einstellungen (neben dem OG-Modus) ausschalten, dann startet LIndy in Untis',
  ]),
  ChangeEntry('2.4.0', 240, 'Start-Tab, fremde Pläne & Animationen', [
    'Neuer Start-Tab: Tests, Schularbeiten und Hausübungen für diese und nächste Woche auf einen Blick',
    'Live-Countdown bis zur Pause, zum Schulbeginn oder zum Schluss, mit der nächsten Stunde und dem Raum',
    'Eigene Tests und Hausübungen eintragen und abhaken',
    'Untis: Pläne von anderen Klassen, Lehrern und Räumen ansehen',
    'Untis leserlicher: Wochentage bleiben oben stehen, Milchglas hinter dem Plan, größere Schrift',
    'Parallelstunden und ganztägige Einträge werden sauber dargestellt (keine abgeschnittenen Buchstaben mehr)',
    'Animationen beim Wechseln von Woche und Tag und beim Tab-Wechsel, auch im Affen³-Modus',
    'Push-Nachricht und Pop-up, sobald eine neue LIndy-Version da ist',
    'Nach jedem Update zeigt LIndy, was neu ist',
    'Der Kalender-Tab heißt jetzt „Indy“',
  ]),
  ChangeEntry('2.3.2', 232, 'Untis per QR-Code', [
    'Untis mit dem QR-Code aus WebUntis verbinden: scannen, Screenshot hochladen oder Link einfügen',
    'Kein Passwort nötig, klappt auch bei Microsoft- oder IServ-Anmeldung',
  ]),
  ChangeEntry('2.3.1', 231, 'Kleinigkeiten', ['Untis: vergangene Tage der Woche sind ausgegraut']),
  ChangeEntry('2.3.0', 230, 'Untis & neue Einstellungen', [
    'Neuer Tab Untis mit Stundenplan im Untis-Format: Vertretungen, Raumänderungen, Entfall, Prüfungen',
    'Einstellungen neu und übersichtlich, immer mit Milchglas',
    'Entsperren per Fingerabdruck, Gesicht oder Handy-Sperre',
  ]),
];

/// Nach einem Update einmal zeigen, was neu ist.
Future<void> showWhatsNewIfUpdated(BuildContext context) async {
  final p = await SharedPreferences.getInstance();
  final seen = p.getInt('seenBuild');
  if (seen != null && seen >= kLindyBuild) return;
  await p.setInt('seenBuild', kLindyBuild);
  // Neu installiert: die Einfuehrung vor der Anmeldung hat schon alles gezeigt
  if (seen == null || !context.mounted) return;
  final news = kChangelog.where((e) => e.build <= kLindyBuild && e.build > seen).take(3).toList();
  if (news.isEmpty || !context.mounted) return;
  await showGlassSheet<void>(context, _WhatsNew(entries: news), title: 'Neu in LIndy $kLindyVersion');
}

class _WhatsNew extends StatefulWidget {
  final List<ChangeEntry> entries;
  const _WhatsNew({required this.entries});
  @override
  State<_WhatsNew> createState() => _WhatsNewState();
}

class _WhatsNewState extends State<_WhatsNew> {
  bool? _notify;

  @override
  void initState() {
    super.initState();
    LindyNative.notifyAllowed().then((v) {
      if (mounted) setState(() => _notify = v);
    });
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 0; i < widget.entries.length; i++)
        Appear(
          index: i,
          child: ChangeBlock(entry: widget.entries[i], first: i == 0),
        ),
      if (_notify == false) ...[
        const SizedBox(height: 6),
        GlassButton(
          label: 'Bei neuen Updates benachrichtigen',
          icon: AppIcons.bell,
          filled: false,
          height: 50,
          onPressed: () async {
            await LindyNative.requestNotify();
            await Future.delayed(const Duration(milliseconds: 800));
            final v = await LindyNative.notifyAllowed();
            if (mounted) setState(() => _notify = v);
          },
        ),
      ],
      const SizedBox(height: 10),
      GlassButton(label: 'Los geht\'s', icon: AppIcons.check, onPressed: () => Navigator.pop(context)),
    ],
  );
}

/// Eine Version im Changelog (auch fuer "Über LIndy").
class ChangeBlock extends StatelessWidget {
  final ChangeEntry entry;
  final bool first;
  const ChangeBlock({super.key, required this.entry, this.first = false});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: ShapeDecoration(
                  color: (first ? accent : on).withValues(alpha: first ? 0.9 : 0.12),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(
                  entry.version,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: first ? onAccent(accent) : on),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(entry.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final it in entry.items)
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6, right: 9),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: first ? accent : on.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(it, style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.88))),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
