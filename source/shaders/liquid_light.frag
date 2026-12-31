// LIndy 3.6.3 – LiquidOS: Licht im Hintergrund, das durch das Glas scheint.
// Vier weiche Lichtseen wandern langsam auf eigenen Bahnen, dazu zwei feine Lichtschweife
// (wie Licht, das durch eine Glaskante faellt). Ruhig, ohne Rauschen. Farben aus dem Hintergrund.
// Wird klein gerechnet und weich hochgezogen, daher guenstig. Ausgabe vormultipliziert,
// die App legt es additiv ueber das Bild.
#version 460 core
#include <flutter/runtime_effect.glsl>

// Reihenfolge = Index in setFloat (vec4 zuerst, damit nichts aufgefuellt werden muss):
// uC1 0-3, uC2 4-7, uSize 8-9, uTime 10, uDark 11, uAmount 12, uSeason 13
uniform vec4 uC1;       // Hauptlicht (rgb 0..1)
uniform vec4 uC2;       // Zweitlicht (rgb 0..1)
uniform vec2 uSize;     // Groesse der Zeichenflaeche in Pixeln
uniform float uTime;    // Sekunden
uniform float uDark;    // 0 hell, 1 dunkel
uniform float uAmount;  // Staerke 0..1
uniform float uSeason;  // 0 aus, 1 Winter (kuehleres, klareres Licht)

out vec4 fragColor;

void main() {
  vec2 p = FlutterFragCoord().xy / uSize.x;   // auf die Breite bezogen
  float asp = uSize.y / uSize.x;
  float t = uTime;

  // Lichtseen
  vec3 col = vec3(0.0);
  float acc = 0.0;
  for (int k = 0; k < 4; k++) {
    float fk = float(k);
    vec2 c = vec2(0.5 + 0.42 * sin(t * (0.050 + 0.013 * fk) + fk * 1.9),
                  asp * (0.5 + 0.40 * sin(t * (0.037 + 0.009 * fk) + fk * 2.7 + 1.1)));
    float r = 0.42 + 0.12 * sin(fk * 1.3 + t * 0.02);
    vec2 d = p - c;
    float g = exp(-dot(d, d) / (r * r) * 2.4);
    col += mix(uC1.rgb, uC2.rgb, fk / 3.0) * g;
    acc += g;
  }

  // zwei feine Lichtschweife, die sich langsam biegen und wandern
  float y1 = asp * (0.34 + 0.06 * sin(t * 0.07)) + 0.10 * sin(p.x * 3.1 + t * 0.21);
  float y2 = asp * (0.68 + 0.05 * sin(t * 0.05 + 2.0)) + 0.08 * sin(p.x * 2.4 - t * 0.17 + 1.3);
  // Quadrat per Multiplikation (pow mit negativer Basis ist in GLSL undefiniert)
  float d1 = (p.y - y1) * 16.0;
  float d2 = (p.y - y2) * 20.0;
  float s1 = exp(-d1 * d1);
  float s2 = exp(-d2 * d2);
  float streak = (s1 * (0.6 + 0.4 * sin(p.x * 2.0 + t * 0.3)) + s2 * 0.7) * smoothstep(0.05, 0.6, acc);

  vec3 white = vec3(1.0);
  vec3 ice = vec3(0.82, 0.92, 1.0);
  col = mix(col, ice * acc, 0.4 * uSeason);
  vec3 rgb = col * 0.5 + mix(white, ice, uSeason) * streak * 0.35;

  // oben etwas mehr Licht (wie von oben einfallend), unten ruhiger
  rgb *= mix(1.0, 0.6, clamp(p.y / asp, 0.0, 1.0));
  // hell: zurueckhaltend, damit nichts ausbleicht
  rgb *= mix(0.38, 1.0, uDark) * uAmount;
  float a = clamp(max(rgb.r, max(rgb.g, rgb.b)), 0.0, 1.0);
  fragColor = vec4(rgb, a);
}
