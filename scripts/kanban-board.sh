#!/usr/bin/env bash
# Export aus dem Kanban-Board. Im geklonten Repository ausführen (gh auth login vorher).
# Für das Project einmalig: gh auth refresh -s project
set -e

# Labels
gh label create "typ: feature" --color FF8A3D --force
gh label create "typ: bug" --color D73A4A --force
gh label create "typ: asset" --color A371F7 --force
gh label create "typ: technik" --color 7FB2FF --force
gh label create "typ: design" --color 8FD18A --force
gh label create "bereich: 3d" --color 5F6B63 --force
gh label create "bereich: audio" --color 5F6B63 --force
gh label create "bereich: export" --color 5F6B63 --force
gh label create "bereich: grafik" --color 5F6B63 --force
gh label create "bereich: physik" --color 5F6B63 --force
gh label create "bereich: skript" --color 5F6B63 --force
gh label create "bereich: szene" --color 5F6B63 --force
gh label create "bereich: ui" --color 5F6B63 --force
gh label create "prio: P1" --color FF8A3D --force
gh label create "prio: P2" --color A7AD9F --force
gh label create "prio: P3" --color A7AD9F --force
gh label create "größe: S" --color C5CBBF --force
gh label create "größe: M" --color C5CBBF --force
gh label create "größe: L" --color C5CBBF --force

# Meilensteine
gh api repos/{owner}/{repo}/milestones -f title="M0 Fundament" >/dev/null || true
gh api repos/{owner}/{repo}/milestones -f title="M1 Stufe 0 spielbar" >/dev/null || true
gh api repos/{owner}/{repo}/milestones -f title="M2 MVP komplett" >/dev/null || true
gh api repos/{owner}/{repo}/milestones -f title="Später" >/dev/null || true

# Issues (Status im Board danach im GitHub Project setzen)
gh issue create --title "Repository und Godot-4-Projekt anlegen" --body "Godot-Version festlegen und ins README. .gitignore (.godot/), Git LFS für Bilder, Audio, Modelle. Branch-Schutz für main.

Epic: Projekt-Fundament
Status im Board: Bereit" --label "typ: technik,prio: P1,größe: S,bereich: export" --milestone "M0 Fundament" --project "Kanban Board"
gh issue create --title "Ordnerstruktur und Autoload-Gerüst" --body "Ordner laut Konzept. Leere Autoloads GameState, EventBus, SaveManager, SteamManager, AudioManager, TimeManager mit statischer Typisierung.

Epic: Projekt-Fundament
Status im Board: Bereit" --label "typ: technik,prio: P1,größe: M,bereich: skript" --milestone "M0 Fundament" --project "Kanban Board"
gh issue create --title "Def-Resource-Klassen Grundgerüst" --body "ResourceDef, BuildingDef, BuildSlotDef, HousingLevelDef, JobDef, MultitoolTierDef, WeaponDef, TowerDef, TowerSlotDef, EnemyDef, WaveDef, StageDef. Erste .tres in data/. Keine Zahlen im Code.

Epic: Projekt-Fundament
Status im Board: Bereit" --label "typ: technik,prio: P1,größe: M,bereich: skript" --milestone "M0 Fundament" --project "Kanban Board"
gh issue create --title "Wirtschafts-Tick mit 10 Ticks pro Sekunde" --body "Fester Tick, getrennt von Rendering und Physik. Pausiert mit dem Pausemenü.

Epic: Wirtschaft und Ressourcen
Status im Board: Bereit" --label "typ: technik,prio: P1,größe: M,bereich: skript" --milestone "M0 Fundament" --project "Kanban Board"
gh issue create --title "First-Person-Controller" --body "Laufen, Sprinten mit Ausdauer, Springen, Ducken, Head-Bobbing abschaltbar. Maus und Tastatur über InputMap.

Epic: Spieler und Steuerung
Status im Board: Bereit" --label "typ: feature,prio: P1,größe: M,bereich: skript,bereich: szene,bereich: physik" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Interaktionssystem mit Hinweistext" --body "Raycast aus der Kamera, Hinweis \"E – …\", Info-Panel-Schnittstelle für Bauplätze und Türme.

Epic: Spieler und Steuerung
Status im Board: Bereit" --label "typ: feature,prio: P1,größe: S,bereich: skript,bereich: ui" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Lichtung als Greybox" --body "Feuerplatz, Mischwald, Bach mit Lehmufer, Hügel, Mineneingang aus CSG oder Primitive Meshes in klaren Farben.

Epic: Welt und Ressourcenquellen
Status im Board: Bereit" --label "typ: feature,prio: P1,größe: M,bereich: szene,bereich: 3d" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "GameState: 7 Ressourcen mit Limit und Produktion pro Sekunde" --body "Holz bis Mithril aus ResourceDef. Signale über EventBus bei Änderung. Sammeln stoppt bei vollem Limit.

Epic: Wirtschaft und Ressourcen
Status im Board: Bereit" --label "typ: feature,prio: P1,größe: M,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Retro-Pixel-Look testen" --body "Testszene: niedrige Render-Auflösung oder Pixel-Shader, Nearest-Filter, Farbstimmung warm am Feuer, kühles Blau nachts. Entscheidung dokumentieren.

Epic: Grafikstil, Assets, Audio
Status im Board: Backlog" --label "typ: design,prio: P2,größe: M,bereich: grafik" --milestone "M0 Fundament" --project "Kanban Board"
gh issue create --title "Debug-Panel (F12, nur Debug-Builds)" --body "Ressourcen und Siedler hinzufügen, Lagerstufe und Tageszeit setzen, Spielgeschwindigkeit, unverwundbar, Nacht oder Boss auslösen.

Epic: Projekt-Fundament
Status im Board: Backlog" --label "typ: technik,prio: P2,größe: M,bereich: ui" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Multitool Stufe 1: Abbau mit automatischer Seite" --body "Axtseite für Bäume, Hackenseite für Lehm und Stein. Ertrag und Tempo aus MultitoolTierDef.

Epic: Wirtschaft und Ressourcen
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: skript,bereich: szene" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Bäume fällen und nachwachsen lassen" --body "7–14 Holz pro Baum, Haltbarkeit nach Größe. Setzlinge wachsen an zufälligen Stellen außerhalb des Lagers nach und geben weniger Holz.

Epic: Welt und Ressourcenquellen
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: szene,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Lehmstellen und Steinvorkommen mit Nachfüllen" --body "Quellen füllen sich nach einiger Zeit wieder auf. Zustand speicherbar.

Epic: Welt und Ressourcenquellen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: szene,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Item-Slots 1–4 und Wechsel" --body "Multitool, Nahkampf, Fernkampf, Fackel. Fackel als Lichtquelle.

Epic: Spieler und Steuerung
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: skript,bereich: ui" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Feuer mit Glut, Licht und Holz nachlegen" --body "Glut 0–100 sinkt langsam, E legt Holz nach. OmniLight3D-Radius und GPUParticles3D hängen an der Glut.

Epic: Feuer und Tag/Nacht
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: szene,bereich: grafik,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Tag/Nacht-Zyklus im TimeManager" --body "8 min Tag, 4 min Nacht aus Defs. DirectionalLight3D, WorldEnvironment, Nebel, wirklich dunkle Nächte.

Epic: Feuer und Tag/Nacht
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: grafik,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Stufe-0-Aufstieg" --body "100 Holz und 60 s über 50 Glut halten. Danach erscheint der erste Wanderer.

Epic: Feuer und Tag/Nacht
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "HUD: Ressourcen, Glut, Leben, Ausdauer, Uhr" --body "Bestand, Limit, Produktion/s. Countdown zur Nacht mit Warnung 30 s vorher. Nur über Signale aktualisiert.

Epic: HUD und Menüs
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: ui" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Große Zahlen formatieren (1.2K, 3.4M)" --body "Eine Hilfsfunktion für alle Anzeigen.

Epic: HUD und Menüs
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: S,bereich: ui" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Bauplatz-System mit Marker3D" --body "Unsichtbar bis freigeschaltet, dann Baustellenmarkierung. Bauen mit E, Baustelle wächst über einige Sekunden. ID verknüpft Marker und BuildSlotDef.

Epic: Bauplätze und Gebäude
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: szene,bereich: skript" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Holzstapel, Werkbank, Schlafplatz am Feuer" --body "Erste drei Gebäude der Stufe 0 auf festen Plätzen, mit Platzhalter-Modellen je Level.

Epic: Bauplätze und Gebäude
Status im Board: Backlog" --label "typ: feature,prio: P1,größe: M,bereich: szene" --milestone "M1 Stufe 0 spielbar" --project "Kanban Board"
gh issue create --title "Werkbank-Menü aus WeaponDefs" --body "Liste per Code aus Defs: Holzknüppel, Schleuder, Kurzbogen. Kosten und Werte im Vergleich zur Ausrüstung.

Epic: Herstellung und Waffen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: ui,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Nahkampf: Holzknüppel mit Treffer-Feedback" --body "Schaden, Tempo, Reichweite, Ausdauerkosten. Schadenszahlen, Aufblitzen, Kamerawackeln abschaltbar.

Epic: Herstellung und Waffen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Fernkampf: Schleuder und Kurzbogen" --body "Unbegrenzte Munition, Spann- und Nachladezeit, Nachladeanzeige im HUD.

Epic: Herstellung und Waffen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript,bereich: physik" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Leben, Tod und Respawn am Feuer" --body "Nach dem Tod kurze Wartezeit, dann Erwachen am Feuer.

Epic: Spieler und Steuerung
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Unterkünfte Stufe 1–2 aufwerten" --body "Schlafplatz zu Zelt auf festen Unterkunftsplätzen, Modell ändert sich sichtbar.

Epic: Bauplätze und Gebäude
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: szene,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Kostenskalierung pro Exemplar (Faktor 1,15)" --body "Faktor pro Typ in der Def änderbar.

Epic: Bauplätze und Gebäude
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: S,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Palisadenring mit Segmenten und Toren" --body "Zu groß: aufteilen in Segment bauen, Tore öffnen automatisch, Schaden und Reparatur.

Epic: Bauplätze und Gebäude
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: L,bereich: szene,bereich: physik" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Erster Siedler kommt ans Feuer" --body "Erscheint aus dem Wald, wenn Schlafplatz frei und Glut hoch genug. Läuft per NavigationAgent3D.

Epic: Siedler und Berufe
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript,bereich: 3d" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Siedlerverwaltung (Tab) mit Berufen" --body "+/- Buttons, Shift für 10, Strg für alle. Erst Sammler und Holzfäller. Produktion über den Tick.

Epic: Siedler und Berufe
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: ui,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Navigationsfläche backen und neu berechnen" --body "Nach Bau eines Gebäudes oder Verschieben eines Turms.

Epic: Welt und Ressourcenquellen
Status im Board: Backlog" --label "typ: technik,prio: P2,größe: M,bereich: physik" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Turmplätze und Bogenturm bauen" --body "Zwei Turmplätze im MVP, Reichweitenkreis beim Bauen.

Epic: Türme und Verteidigung
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: szene,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Turm bemannen: Siedler oder Spieler" --body "Zu groß: aufteilen in Siedler mit Zielpriorität und Spieler-Turmansicht mit +50 % Schaden.

Epic: Türme und Verteidigung
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: L,bereich: skript,bereich: ui" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Turm verschieben (nur tagsüber)" --body "Level bleibt erhalten, Abbau und Wiederaufbau in einigen Sekunden.

Epic: Türme und Verteidigung
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: M,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Verteidigungsplan (M) als Draufsicht" --body "Turmplätze, Türme, Reichweiten, Besetzung, Angriffsrichtungen der nächsten Welle.

Epic: Türme und Verteidigung
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: M,bereich: ui" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Gegner-Grundlage: Ratte und Wolf" --body "EnemyDef, Navigation zum Lager, Angriff auf Mauer, Turm, Siedler, Spieler.

Epic: Gegner und Wellen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript,bereich: 3d" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Wellen-Spawner mit WaveDef" --body "Spawn außerhalb der Sicht, Ankündigung per Geräusch, max. 60 aktiv, Rest in Schüben. Welle endet bei Sieg oder Morgen.

Epic: Gegner und Wellen
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Feuerschein schwächt schwache Gegner" --body "Ratten und Wölfe fliehen oder werden geschwächt im Lichtradius.

Epic: Gegner und Wellen
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: S,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Hauptmenü und Pausemenü" --body "Neues Spiel, Laden, Optionen, Credits, Beenden. Esc pausiert das Spiel.

Epic: HUD und Menüs
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: S,bereich: ui" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "SaveManager mit JSON-Slots" --body "user://saves/, mehrere Slots, Versionsnummer, Autosave jeden Morgen und beim Beenden.

Epic: Speichern und Steam
Status im Board: Backlog" --label "typ: feature,prio: P2,größe: M,bereich: skript" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "SteamManager mit Fallback" --body "Spiel startet ohne Steam-Client, Steam-Funktionen werden still deaktiviert.

Epic: Speichern und Steam
Status im Board: Backlog" --label "typ: technik,prio: P3,größe: S,bereich: export" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Platzhalter-Sounds: Abbau, Feuer, Nachtwarnung" --body "AudioManager mit Bussen Gesamt, Musik, Effekte, Umgebung.

Epic: Grafikstil, Assets, Audio
Status im Board: Backlog" --label "typ: asset,prio: P3,größe: M,bereich: audio" --milestone "M2 MVP komplett" --project "Kanban Board"
gh issue create --title "Optionsmenü mit Grafik, Maus, Audio, Tastenbelegung" --body "Getrennt vom Spielstand gespeichert. Später aufteilen.

Epic: HUD und Menüs
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: ui" --milestone "Später" --project "Kanban Board"
gh issue create --title "Moral der Siedler" --body "Aus Feuer, Unterkunftsqualität und Nächten. Bonus oder Malus auf Produktion.

Epic: Siedler und Berufe
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: M,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Mine: abbaubares Erdreich mit Erzadern (Spike)" --body "Technik klären: Voxel, Chunks oder Mesh-Deformation? Erst Prototyp, dann aufteilen. Später Seil und Aufzug.

Epic: Welt und Ressourcenquellen
Status im Board: Backlog" --label "typ: design,prio: P3,größe: L,bereich: 3d,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "GodotSteam: Achievements, Cloud, Rich Presence" --body "Statistiken und \"Stufe 3 – Nacht 27\" als Rich Presence.

Epic: Speichern und Steam
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: export" --milestone "Später" --project "Kanban Board"
gh issue create --title "Eigene Modelle statt Platzhalter" --body "Pfade stehen in den Defs. Reihenfolge: Multitool, Feuer, Bäume, Gebäude Stufe 0.

Epic: Grafikstil, Assets, Audio
Status im Board: Backlog" --label "typ: asset,prio: P3,größe: L,bereich: 3d,bereich: grafik" --milestone "Später" --project "Kanban Board"
gh issue create --title "Stufe 1 komplett: Lager" --body "Sammelplatz, Holzfällerplatz, Lehmgrube, Lagerplatz. Aufstieg 500 Holz, 300 Lehm, 5 Siedler.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: szene,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Stufe 2: Siedlung" --body "Stein, Steinbruch, Feuerstelle, Brennofen, Speerschleuder, Feuerkorb-Turm, Wildschweine, Banditen.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: szene,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Stufe 3: Dorf" --body "Kupfer, Schmiede, Waffenkammer, Heilerhütte, Katapult, Goblins, Riesenspinnen.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: szene,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Stufe 4: Stadt" --body "Eisen, Gold, Markt, Kaserne, Armbrustturm, Balliste, Orks, Bergtrolle.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: szene,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Stufe 5: Festung und Aschedrache" --body "Mithril, Runenschmiede, Tempel, Runenturm, Ewige Flamme, Endboss.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: szene,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Bosse alle 5 Nächte" --body "Eigene Lebensleiste oben, mehr Beute.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: feature,prio: P3,größe: L,bereich: skript,bereich: ui" --milestone "Später" --project "Kanban Board"
gh issue create --title "Prestige: Das Ewige Feuer" --body "Reset nach dem Drachen, Ewige Glut für dauerhafte Boni.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: design,prio: P3,größe: L,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Balancing-Pass je Stufe (20–40 min)" --body "Mit Debug-Panel und Zeitmessung durchspielen.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: design,prio: P3,größe: L,bereich: skript" --milestone "Später" --project "Kanban Board"
gh issue create --title "Steam-Store-Seite und Release vorbereiten" --body "Capsule-Bilder, Trailer, Windows-Build, Linux-Export prüfen.

Epic: Spätere Stufen und Release
Status im Board: Backlog" --label "typ: technik,prio: P3,größe: L,bereich: export" --milestone "Später" --project "Kanban Board"