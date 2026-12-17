# Lagerprogramm für Zuhause

## Aktuelle Version: v0.9.3

### v0.9.0 – Mehrere Einkaufslisten und erweiterte Produktsuche
- Mehrere Einkaufslisten pro Haushalt erstellen, wechseln, umbenennen und löschen; die letzte Liste bleibt erhalten.
- Bestehende Einträge werden bei der Supabase-Migration automatisch einer Standard-Einkaufsliste zugeordnet.
- Produktsuche erweitert auf bis zu 100 Treffer je Open-Facts-Datenbank sowie bis zu 100 lokale Produktdatensätze.
- Neue Supabase-Migration: `supabase/multiple_shopping_lists.sql` (einmalig im SQL Editor ausführen).

### v0.8.5 – Sortierung im Lagerbestand
- Lagerbestand startet standardmäßig nach Artikelnamen A–Z und kehrt nach dem Hinzufügen oder Bearbeiten eines Artikels zur Standardsortierung zurück.
- Tabellenüberschriften für Artikel, Kategorie, Menge, Status und Lagerort schalten die Sortierung um; erneutes Anklicken kehrt die Reihenfolge um.

### v0.8.4 – Einkaufsliste und Navigation
- Bearbeiten- und Löschen-Aktionen bleiben am rechten Rand ausgerichtet.
- Einkauf übernehmen blockiert parallele Klicks, entfernt erfolgreich übernommene Einträge direkt und aktualisiert die installierte Liste; mehrere Einträge desselben Lagerartikels werden korrekt aufsummiert.
- Die zuletzt geöffnete App-Seite bleibt nach einem Neuladen erhalten.

### v0.8.3 – Einkauf übernehmen und Barcode
- Abgehakte Einkäufe in den Lagerbestand übernehmen; vorhandene Mengen werden addiert, neue Artikel mit Standardwerten angelegt.
- Barcode-Scan in der Einkaufsliste; Produktdaten wie PZN und Anmerkungen werden beim Übernehmen in den Lagerbestand mitgeführt.

### v0.8.0 – Einkaufsliste
- Artikel manuell hinzufügen, als erledigt markieren und aus der Liste entfernen.
- Nachkaufartikel aus dem Lagerbestand gesammelt übernehmen; Menge und Lagerort werden mitgeführt.
- Einkaufsliste wird haushaltsbezogen in Supabase gespeichert und per Realtime zwischen Geräten synchronisiert.
- Einmalig `supabase/shopping_list.sql` im SQL Editor des bestehenden Supabase-Projekts ausführen.

### v0.7.2 – Bestandsübersicht
- Übersicht für ausreichende, knappe und aufgebrauchte Bestände sowie Nachkaufbedarf.

### v0.7.1 – Suche und Filter
- Lagerbestand nach Artikelname, Beschreibung, Barcode und Lagerort durchsuchen.
- Nach Kategorien inklusive Unterkategorien und nach Lagerorten filtern.
- Bestände mit „Nachkaufen“, „Wird knapp“ und „Aufgebraucht“ gezielt anzeigen.


### v0.9.2
- Einkaufsliste erstellen, umbenennen und löschen über einheitliche App-Dialoge statt Browser-Pop-ups.
- Barcode-Suche mit direktem Produktabruf und exaktem Such-Fallback über Open Facts verbessert.


### v0.9.2
- Kategorie-Auswahllisten zeigen Kategorien hierarchisch unter ihren übergeordneten Kategorien.
- Einkaufsliste: optionales Gewichts-/Packungsgrößenfeld, das nur bei Eingabe als Zusatzinfo angezeigt wird.
- Neue Supabase-Migration: `supabase/shopping_item_weight.sql`.


### v0.9.3
- Mobile Einkaufsliste: Artikel-, Mengen- und Gewichtsangaben werden untereinander und ohne Überlauf dargestellt.
- Barcode-Scan und Hinzufügen sind auf kleinen Bildschirmen kompakt in einer eigenen Aktionszeile angeordnet.
