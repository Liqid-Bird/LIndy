LIndy – Werkzeuge (nicht Teil der App)
======================================
walls.py / engine.py: die Hintergruende der System-Designs (ab 3.6).
  python3 walls.py preview   -> Vorschaubilder in out/ (braucht numpy und Pillow)
  python3 walls.py dart      -> schreibt lib/ui/walls_data.dart neu (Pfad oben in walls.py anpassen)
Die App zeichnet dieselben Befehle selbst (lib/ui/walls.dart), es liegen keine Bilder mehr in der APK.
3.6.2: zwei neue Befehle – 7 BAND (flaches Band mit runden Enden, Raster, Leuchtkante) und
  8 DOTSX (Punkte als weichgezeichnete Leuchtebene: LEDs, Sterne, Funken). Beide auch in walls.dart.
3.6.3: shader_preview.py rechnet shaders/liquid_light.frag in numpy nach (nur Vorschau). Saison-Akzente:
  walls.py season_ops / SEASONS -> _wallSeason in walls_data.dart.
