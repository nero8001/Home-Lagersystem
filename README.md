# Lagerprogramm für Zuhause

## Aktuelle Version: v0.8.5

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
