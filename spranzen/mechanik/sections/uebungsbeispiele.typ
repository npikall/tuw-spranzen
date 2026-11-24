/*
 * Copyright (C) 2026 npikall.
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the MIT License; see the LICENSE file for details.
 */

#import "@local/spranzen:0.1.0": *

#let angabe(body) = gc.example(title: [Angabe], body)
#let fig(name, w: 60%) = align(center, image(
  "bilder/" + name + ".png",
  width: w,
))

= Übungsbeispiele mit Lösungsweg

Jedes Beispiel nennt die Angabe und rechnet dann in drei Schritten: Formel, eingesetzte
Werte, Ergebnis. Beispiele ohne Zahlenwerte bleiben in Variablen. Die Ergebnisse
stimmen mit den Musterergebnissen der Übungsblätter überein.

// ---------------------------------------------------------------------------
== Biegelinie

=== Bsp. B1: Eingespannter Träger mit Dreieckslast

#angabe[
  Träger der Länge $l$, bei $a$ eingespannt und bei $b$ gelenkig gelagert,
  $E I = "konst."$ Dreieckslast $p(x) = p_0 x \/ l$.
  *Gesucht:* $m$, $w(x)$, $M(x)$, $V(x)$, $M_max$ mit Ort, $M_a$.
  #fig("B1", w: 45%)
]

*1) Unbestimmtheit:* 4 Lagerreaktionen (Einspannung 3, Gelenklager 1) und 3
Gleichgewichtsbedingungen: $m = 4 - 3 = 1$.

*2) Biegelinie:* Mit $M = -E I w''$ und $V = M'$ gilt $E I w'''' = p(x)$. Viermal
integrieren:
$
  E I w''' & = (p_0 x^2)/(2 l) + C_1 \
   E I w'' & = (p_0 x^3)/(6 l) + C_1 x + C_2 \
    E I w' & = (p_0 x^4)/(24 l) + C_1 x^2/2 + C_2 x + C_3 \
     E I w & = (p_0 x^5)/(120 l) + C_1 x^3/6 + C_2 x^2/2 + C_3 x + C_4
$
Randbedingungen: $w(0) = 0 arrow.r.double C_4 = 0$ und $w'(0) = 0 arrow.r.double C_3 = 0$.
Am Gelenk gilt $M(l) = 0$, also $w''(l) = 0$, und $w(l) = 0$:
$
  w''(l) = 0: quad (p_0 l^2)/6 + C_1 l + C_2 = 0 \
  w(l) = 0: quad (p_0 l^2)/20 + C_1 l + 3 C_2 = 0
$
Zweite minus erste Gleichung: $-7/60 p_0 l^2 + 2 C_2 = 0$. Damit
$
  C_2 = 7/120 p_0 l^2, quad C_1 = -(p_0 l)/6 - C_2/l = -9/40 p_0 l
$
$
  w(x) = (p_0 l^4)/(240 E I) [2 (x/l)^5 - 9 (x/l)^3 + 7 (x/l)^2]
$

*3) Schnittgrößen:*
$
  M(x) = -E I w'' = -(p_0 l^2)/120 [20 (x/l)^3 - 27 x/l + 7], quad
  V(x) = M' = -(p_0 l)/40 [20 (x/l)^2 - 9]
$

*4) Maximales Feldmoment:* $V = 0 arrow.r.double 20 (x\/l)^2 = 9$, also
$x\/l = 3 \/ (2 sqrt(5)) = 0.671$. Einsetzen in $M$:
$
  M_max = -(p_0 l^2)/120 (20 dot 0.671^3 - 27 dot 0.671 + 7)
  = -(p_0 l^2)/120 (6.04 - 18.11 + 7) = 0.0423 p_0 l^2
$
(exakt $(27 sqrt(5) - 35) \/ 600 dot p_0 l^2$).

*5) Einspannmoment:* $M_a = M(0) = -(p_0 l^2)/120 dot 7 = -7/120 p_0 l^2$.

=== Bsp. B2: Fachwerk und Biegeträger

#angabe[
  Fachwerk $a - c$ und Biegeträger $b - c - d$. $l = 3 "m"$, $E I = 20 "kNm"^2$,
  $F_1 = 10 "kN"$, $F_2 = 20 "kN"$. Dreieckslast auf $c d$: $p_0 = 10 "kN/m"$ bei $c$,
  null bei $d$. $B_H$ zählt positiv nach links (wie in der Skizze).
  *Gesucht:* $B_H$ und $S_1$ mit PvV, $M(x)$ und $w(x)$ in $c d$ mit
  $w(0) = 0.113 "m"$, $w'(0) = 0.375$.
  #fig("B2", w: 65%)
]

Resultierende der Dreieckslast: $R = 1/2 p_0 dot l/2 = 7.5 "kN"$ im Abstand $l\/6$ von $c$.

*1a) $B_H$:* Ohne $B_H$ dreht das Fachwerk um $a$. Der Knoten $c$ bewegt sich vertikal.
Der Pol des Balkens liegt auf der Vertikalen durch $b$ ($b$ bewegt sich horizontal) und auf
der Horizontalen durch $c$ ($c$ bewegt sich vertikal), also in $c$. Das Fachwerk bleibt in Ruhe. Der Balken dreht um $delta phi$, $b$ wandert
um $l delta phi$ nach links. $F_1$ wandert $l\/2 dot delta phi$ nach links, $R$ wandert
$l\/6 dot delta phi$ nach unten:
$
  B_H l + F_1 l/2 + R l/6 = 0 quad arrow.r.double quad
  B_H = -(F_1/2 + R/6) = -(10/2 + 7.5/6) = -6.25 "kN"
$

*1b) $S_1$:* Ohne Stab 1 bilden die Stäbe 2, 3, 5 eine Scheibe $m n c$ ($m$ oberer
Mittelknoten, $n$ unterer Knoten). Ihr Pol liegt auf der Geraden von Stab 4 ($a m$,
horizontal) und auf der Vertikalen durch $c$ (der Balken dreht um $b$). Das ist wieder
$c$. Der Balken bleibt in Ruhe. Die Scheibe dreht um $delta phi$:
- $n$ liegt bei $(-l, -l\/2)$ relativ zu $c$ und wandert $(l\/2, -l) delta phi$.
- Stab 1 hat die Richtung $(2, -1)\/sqrt(5)$. Seine Längung ist
  $(l\/2 dot 2 + l dot 1) delta phi \/ sqrt(5) = 2 l delta phi \/ sqrt(5)$.
- $F_1$ wandert $l\/2 dot delta phi$ nach rechts, $F_2$ in $m$ wandert $l delta phi$ nach
  unten.
$
  F_1 l/2 + F_2 l - S_1 (2 l)/sqrt(5) = 0 quad arrow.r.double quad
  S_1 = sqrt(5)/2 (F_1/2 + F_2) = sqrt(5)/2 (5 + 20) = 27.95 "kN"
$

*2) Momentenfunktion:* $x$ von $c$ nach $d$. Der Teil rechts vom Schnitt hat die Länge
$s = l\/2 - x$, die Last am Schnitt ist $q = p_0 s \/ (l\/2)$. Die Resultierende
$q s \/ 2 = p_0 s^2 \/ l$ wirkt im Abstand $s\/3$:
$
  M(x) = -(p_0 s^2)/l dot s/3 = -(p_0)/(3 l) (l/2 - x)^3 = -10/9 (1.5 - x)^3 \
  = 1.111 x^3 - 5.000 x^2 + 7.500 x - 3.750 "kNm"
$

*3) Biegelinie:* $E I w'' = -M$, mit $E I = 20 "kNm"^2$:
$
  w'' = 1/18 (1.5 - x)^3 quad arrow.r.double quad
  w' = -1/72 (1.5 - x)^4 + C_1, quad
  w = 1/360 (1.5 - x)^5 + C_1 x + C_2
$
$
  w'(0) = 0.375: quad C_1 = 0.375 + 1.5^4/72 = 0.4453 \
  w(0) = 0.113: quad C_2 = 0.113 - 1.5^5/360 = 0.0919
$
Ausmultipliziert:
$
  w(x) = -0.0028 x^5 + 0.0208 x^4 - 0.0625 x^3 + 0.0938 x^2 + 0.3750 x + 0.113 "m"
$

=== Bsp. B3: Biegeträger mit Fachwerk

#angabe[
  Biegeträger $a - b - c$ ($E I$) und ideales Fachwerk $b - h$. $l = 2 "m"$,
  $F_1 = 22 "kN"$ (horizontal, nach rechts, in $g$), $F_2 = 16 "kN"$ in $c$ unter
  $45 degree$ nach links unten.
  *Gesucht:* $A_H$ und $S_8$ mit PvV, $w(x)$ im Bereich $a - b$ mit $w_b$ als bekannte Größe.
  #fig("B3", w: 65%)
]

Koordinaten mit Ursprung $a$, $x$ nach rechts, $y$ nach oben:
$a = (0, 0)$, $b = (3 l, 0)$, $c = (4 l, -l)$, $g = (2 l, -2 l)$, $h = (l, -3 l)$.
Die Komponenten von $F_2$ sind $(-1, -1) dot F_2\/sqrt(2)$. Das Fachwerk ist
dreiecksvernetzt, also eine starre Scheibe II mit Pol $h$. Der Balken ist Scheibe I.
$b$ ist ihr gemeinsames Gelenk.

*1a) $A_H$:* Ohne die horizontale Lagerung in $a$ liegt der Pol $P_I$ auf der Vertikalen
durch $a$ und auf der Geraden $h b$. Die Gerade $h b$ hat die Steigung $3\/2$, also
$P_I = (0, -9 l\/2)$. Aus der Gleichheit der Geschwindigkeit in $b$ folgt
$delta phi_(I I) = 3/2 delta phi$. Verschiebungen (je mal $delta phi$):
$
  a: (-9 l/2, 0), quad c: (-7 l/2, 4 l), quad g: 3/2 (-l, l)
$
$
  -9/2 l A_H + F_2/sqrt(2) (7/2 l - 4 l) - 3/2 l F_1 = 0 \
  arrow.r.double quad
  A_H = -(F_2\/(2 sqrt(2)) + 3\/2 F_1)/(9\/2) = -(5.66 + 33)/4.5 = -8.59 "kN"
$

*1b) $S_8$:* Ohne Stab 8 stützt nur Stab 9 die Scheibe II. Ihr Pol $P_(I I)$ liegt auf der
Geraden von Stab 9 ($y = x - 4 l$) und auf der Geraden $a b$ ($y = 0$):
$P_(I I) = (4 l, 0)$. Die Scheibe I dreht um $a$. Aus der Geschwindigkeit in $b$ folgt
$delta phi_(I I) = -3 delta phi$. Verschiebungen (je mal $delta phi$):
$
  c: (l, 4 l), quad g: (-6 l, 6 l), quad f: (-6 l, 9 l)
$
Der Knoten $h$ ist fest, Stab 8 ist senkrecht. Seine Längung ist die Vertikalverschiebung
von $f$, also $9 l delta phi$:
$
  -F_2/sqrt(2) (l + 4 l) - 6 l F_1 - 9 l S_8 = 0 quad arrow.r.double quad
  S_8 = -((5 dot 16)/sqrt(2) + 6 dot 22)/9 = -(56.57 + 132)/9 = -20.95 "kN"
$

*2) Biegelinie $a - b$:* Auf $a - b$ wirkt keine Streckenlast, also $E I w'''' = 0$.
Integration von $x = 0$ bei $a$ bis $b$ bei $x = 3 l$:
$
  E I w''' = C_1, quad E I w'' = C_1 x + C_2, quad
  E I w' = C_1 x^2/2 + C_2 x + C_3 \
  E I w = C_1 x^3/6 + C_2 x^2/2 + C_3 x + C_4
$
*a) Randbedingungen:*
- $w(0) = 0$ und $M(0) = 0$, also $w''(0) = 0$ (Gelenk in $a$).
- $w(3 l) = w_b$.
- Das Moment in $b$ folgt aus dem Teil $b - c$ als Kragarm. Beide Komponenten von $F_2$
  haben den Hebelarm $l$ und drehen gleichsinnig:
  $M_b = -(F_2\/sqrt(2)) l - (F_2\/sqrt(2)) l = -sqrt(2) F_2 l$. Mit $M = -E I w''$ gilt
  $w''(3 l) = sqrt(2) F_2 l \/ (E I)$.

*b) Konstanten:*
$
  C_4 = 0, quad C_2 = 0, quad
  3 l C_1 = sqrt(2) F_2 l quad arrow.r.double quad C_1 = sqrt(2)/3 F_2 \
  E I w_b = C_1 (27 l^3)/6 + 3 l C_3 quad arrow.r.double quad
  C_3 = (E I w_b)/(3 l) - sqrt(2)/2 F_2 l^2
$
*c) Biegelinie:*
$
  w(x) = x/(E I) [sqrt(2)/18 F_2 x^2 + (E I w_b)/(3 l) - sqrt(2)/2 F_2 l^2]
  = x/(72 E I) [4 sqrt(2) F_2 x^2 + (24 E I w_b)/l - 36 sqrt(2) F_2 l^2]
$

// ---------------------------------------------------------------------------
== Festkörperdynamik

=== Bsp. D1: Rad, Masse und Seil

#angabe[
  Rad ($m_1$, $a$) rollt ohne Gleiten. Masse $m_2$ reibungsfrei geführt. Stäbe 1, 2 und
  Rolle masselos, Seil 3 undehnbar. Feder $k$ am obersten Radpunkt, Dämpfer $c$ an $m_2$.
  $F(t) = F_0 cos(nu t)$. $x$ ist die Verschiebung des horizontal geführten Punktes $b$.
  *Gesucht:* Bewegungsgleichung (Impuls- und Drallsatz, Leistungssatz), $omega_0$,
  $x_(s t)$ für $F = F_0$.
  #fig("D1", w: 65%)
]

*Kinematik:* Stab 1 ist horizontal, der Radmittelpunkt bewegt sich also um $x$. Rollen:
$omega = dot(x)\/a$, der oberste Punkt bewegt sich um $2x$, die Feder dehnt sich um $2x$.
Stab 2 verbindet zwei horizontal geführte Punkte unter $45 degree$, also bewegt sich
$m_2$ ebenfalls um $x$.

*1a) Impuls- und Drallsatz.* $N_1$ ist die Horizontalkraft von Stab 1 auf den
Radmittelpunkt, $H$ die Haftkraft im Berührpunkt, $N_2$ die Horizontalkomponente von Stab 2
auf $m_2$. Die Federkraft am obersten Punkt ist $k dot 2x$.
$
  "Rad, Impuls:" quad m_1 dot.double(x) = N_1 + H - 2 k x \
  "Rad, Drall um den Mittelpunkt:" quad m_1 a^2/2 dot dot.double(x)/a = -(H + 2 k x) a
  quad arrow.r.double quad H = -m_1/2 dot.double(x) - 2 k x \
  arrow.r.double N_1 = 3/2 m_1 dot.double(x) + 4 k x \
  m_2: quad m_2 dot.double(x) = N_2 - c dot(x) \
  "Knoten" b "(masselos):" quad F(t) = N_1 + N_2
$
Einsetzen von $N_1$ und $N_2$ in die letzte Gleichung:
$ (3/2 m_1 + m_2) dot.double(x) + c dot(x) + 4 k x = F(t) $

*1b) Leistungssatz:* $dot(T) + dot(U) + P_c = P_F$ mit
$T = 1/2 m_1 dot(x)^2 + 1/2 (m_1 a^2/2)(dot(x)\/a)^2 + 1/2 m_2 dot(x)^2
= 1/2 (3/2 m_1 + m_2) dot(x)^2$ und $U = 1/2 k (2x)^2$:
$
  (3/2 m_1 + m_2) dot(x) dot.double(x) + 4 k x dot(x) + c dot(x)^2 = F dot(x)
$
Kürzen mit $dot(x)$ gibt dieselbe Gleichung.

*2) Eigenkreisfrequenz:* $omega_0 = sqrt(k_"ers" \/ m_"ers")$ mit $k_"ers" = 4k$:
$ omega_0 = sqrt((4 k)/(3\/2 m_1 + m_2)) $

*3) Statische Lage:* $dot(x) = dot.double(x) = 0$, $F = F_0$: $4 k x_(s t) = F_0$, also
$x_(s t) = F_0 \/ (4 k)$.

=== Bsp. D2: Scheibe, Umlenkrolle und Masse auf der Schiefen Ebene

#angabe[
  Masse $m_1$ gleitet reibungsfrei auf einer Ebene unter $45 degree$ (Koordinate $x$ entlang
  der Ebene, $F(t)$ in $x$-Richtung). Das Seil haftet an der Scheibe ($m_2$, $r_2$), sein
  oberes Ende ist an der Wand befestigt. Die Scheibenmitte ist horizontal verschieblich und
  mit Feder $k$ und Dämpfer $c$ parallel an der Wand gehalten. Die Rolle ist masselos.
  Im Zustand $x = 0$ ist die Feder entspannt.
  #fig("D2", w: 65%)
]

*1) Freiheitsgrade:* Das Seil ist undehnbar und haftet. Es gibt *1 Freiheitsgrad* $x(t)$.

*Kinematik:* Das Seilende an der Wand steht still. Der Momentanpol der Scheibe liegt am
oberen Seilpunkt. Der untere Seilpunkt bewegt sich mit $dot(x)$, also doppelt so schnell
wie die Mitte:
$
  v_C = dot(x)/2, quad omega_2 = v_C/r_2 = dot(x)/(2 r_2), quad "Feder und Dämpfer:" x/2
$

*2) Bewegungsgleichung (Leistungssatz):*
$
  T = 1/2 m_1 dot(x)^2 + 1/2 m_2 (dot(x)/2)^2 + 1/2 (m_2 r_2^2/2) (dot(x)/(2 r_2))^2
  = 1/2 (m_1 + 3/8 m_2) dot(x)^2 \
  U = 1/2 k (x/2)^2 - m_1 g x sin 45 degree, quad P_c = c (dot(x)/2)^2, quad P_F = F dot(x)
$
$
  (m_1 + 3/8 m_2) dot(x) dot.double(x) + k/4 x dot(x) - m_1 g/sqrt(2) dot(x)
  + c/4 dot(x)^2 = F dot(x) \
  arrow.r.double quad (m_1 + 3/8 m_2) dot.double(x) + c/4 dot(x) + k/4 x = F(t) + (m_1 g)/sqrt(2)
$

*3) Ruhelage:* $F = 0$, $dot(x) = dot.double(x) = 0$:
$
  k/4 x_(s t) = (m_1 g)/sqrt(2) quad arrow.r.double quad x_(s t) = (4 m_1 g)/(k sqrt(2))
$

*4) Partikulärlösung* ($c = 0$, $F = F_0 sin nu t$, Auslenkung aus der Ruhelage): Ansatz
$x_p = X sin nu t$:
$
  -(m_1 + 3/8 m_2) nu^2 X + k/4 X = F_0 quad arrow.r.double quad
  X = F_0/(k\/4 - nu^2 (m_1 + 3\/8 m_2)) = (8 F_0)/(2 k - nu^2 (8 m_1 + 3 m_2))
$

=== Bsp. D3: Zwei Scheiben, Block und Stäbe

#angabe[
  Punktmasse $m_1 = m$ (Block), Scheiben $m_2 = m$ (rollt auf der Ebene) und $m_3 = m\/4$
  (fest gelagert), Radius $a$, Feder $k$, Dämpfer $c$. Ebene unter $45 degree$ reibungsfrei,
  $F(t) = F_0 sin nu t$. Stäbe 1, 2, 3 masselos. Das Seil haftet an den Scheiben.
  #fig("D3", w: 55%)
]

*Kinematik:* Stab 3 verbindet $m_1$ mit der Mitte von $m_2$, diese bewegt sich also um $x$.
Die Scheibe $m_2$ rollt: $omega_2 = dot(x)\/a$. Der Seilpunkt auf der Scheibe $m_2$ bewegt sich
doppelt so schnell wie die Mitte, also um $2x$. Damit gilt $omega_3 = 2 dot(x)\/a$ und die
Feder dehnt sich um $2x$.

*1) Bewegungsgleichung:*
$
  T = 1/2 m dot(x)^2 + 1/2 m dot(x)^2 (1 + 1/2) + 1/2 (m/4 a^2/2) (2 dot(x)/a)^2
  = (1/2 + 3/4 + 1/4) m dot(x)^2 = 1/2 (3 m) dot(x)^2 \
  U = 1/2 k (2x)^2 - (m_1 + m_2) g x sin 45 degree, quad P_c = c (2 dot(x))^2
$
$
  3 m dot(x) dot.double(x) + 4 k x dot(x) - 2 m g/sqrt(2) dot(x) + 4 c dot(x)^2 = F dot(x)
  quad arrow.r.double quad
  3 m dot.double(x) + 4 c dot(x) + 4 k x = F(t) + m g sqrt(2)
$

*2) Ruhelage:* $4 k x_(s t) = m g sqrt(2) arrow.r.double x_(s t) = (m g sqrt(2))/(4 k)$.

*3a) Eigenkreisfrequenz:* $omega_0 = sqrt(4k\/(3 m))$.

*3b) Partikulärlösung* ($c = 0$): Ansatz $x_p = X sin nu t$, mit $4 k = 3 m omega_0^2$:
$
  -3 m nu^2 X + 3 m omega_0^2 X = F_0 quad arrow.r.double quad
  X = F_0/(3 m omega_0^2 (1 - nu^2\/omega_0^2))
$

*3c) Stabkräfte* (ohne Gewichtskraft, Zugkraft positiv): Im Lastknoten stehen die
orthogonalen Stäbe 1 und 2 unter $45 degree$ zur Ebene. Die Zerlegung von $F$ gibt
$S_1 = S_2 = F\/sqrt(2)$:
$ S_1 = S_2 = sqrt(2)/2 F_0 sin nu t $
Auf $m_1$ wirken $F$ und $S_3$ in $x$-Richtung. Mit $dot.double(x)_p = -nu^2 x_p$ und
$r = nu^2\/omega_0^2$:
$
  m dot.double(x) = F - S_3 quad arrow.r.double quad
  S_3 = F + m nu^2 x_p
  = F_0 sin nu t (1 + (m nu^2)/(3 m omega_0^2 (1 - r)))
  = (3 - 2 r)/(3 (1 - r)) F_0 sin nu t
$

=== Bsp. D4: Rahmen mit zwei Riegeln

#angabe[
  Riegel $m_1 = m_2 = m$ (starr), masselose Stützen mit $E I$ und Länge $l$,
  Federn $k_1 = k_2 = 4k$ in Serie, Dämpfer $c$ zwischen den Riegeln, $k = 3 E I \/ l^3$.
  *Gesucht:* Ersatzsystem, Bewegungsgleichungen, $omega_1$ und $omega_2$ für $c = 0$.
  #fig("D4", w: 60%)
]

*1) Steifigkeiten:* Stützensteifigkeit Kragarm eingespannt-gelenkig $3 E I\/l^3 = k$,
beidseitig eingespannt $12 E I\/l^3 = 4k$.
$
  k_A = 2 dot k + 4k = 6k quad "(2 Randstützen gelenkig, Mittelstütze eingespannt)" \
  k_B = 2 dot 4k = 8k quad "(2 Stützen beidseitig eingespannt)" \
  k_C = (4k dot 4k)/(4k + 4k) = 2k quad "(Serienschaltung)"
$
Ersatzsystem: $m_1$ hängt mit $k_A$ am Boden. $m_1$ und $m_2$ sind mit $k_B$ und $c$
verbunden. $m_2$ hängt mit $k_C$ an der Wand.

*2) Bewegungsgleichungen:*
$
  m dot.double(x)_1 + c (dot(x)_1 - dot(x)_2) + k_A x_1 + k_B (x_1 - x_2) = 0 \
  m dot.double(x)_2 + c (dot(x)_2 - dot(x)_1) + k_B (x_2 - x_1) + k_C x_2 = 0
$
$
  mat(m, 0; 0, m) dot.double(arrow(x)) + mat(c, -c; -c, c) dot(arrow(x))
  + mat(14 k, -8 k; -8 k, 10 k) arrow(x) = arrow(0)
$
mit $k_A + k_B = 14 k$ und $k_B + k_C = 10 k$.

*3a) Eigenkreisfrequenzen:* $det(bold(K) - omega^2 bold(M)) = 0$ mit $lambda = m omega^2 \/ k$:
$
  (14 - lambda)(10 - lambda) - 64 = lambda^2 - 24 lambda + 76 = 0 quad arrow.r.double quad
  lambda_(1,2) = 12 plus.minus sqrt(144 - 76) = 12 plus.minus 8.25 \
  omega_1 = sqrt(3.75) sqrt(k\/m) = 1.94 sqrt(k\/m), quad
  omega_2 = sqrt(20.25) sqrt(k\/m) = 4.50 sqrt(k\/m)
$

=== Bsp. D5: Rahmen mit Stab, Feder und Dämpfer

#angabe[
  Starrer Balken $m_1$ (horizontal, translatorisch), starrer Stab $m_2$ der Länge $l$ (um den
  Fußpunkt drehbar), Stütze mit $k_1$ (masselos). Feder $k_2$ und Dämpfer $c$ greifen
  in der Höhe $l\/2$ am Stab an. $x(0) = x_0$, $dot(x)(0) = v_0$.
  #fig("D5", w: 45%)
]

*Kinematik:* Der Stab dreht um den Fuß, $phi = x\/l$. Feder und Dämpfer in $l\/2$ bewegen
sich um $x\/2$.

*1) und 2) Ersatzgrößen:* Aus den Energien und der Dissipation:
$
  T = 1/2 m_1 dot(x)^2 + 1/2 (m_2 l^2/3)(dot(x)\/l)^2 = 1/2 (m_1 + m_2/3) dot(x)^2 \
  U = 1/2 k_1 x^2 + 1/2 k_2 (x\/2)^2 = 1/2 (k_1 + k_2/4) x^2, quad
  P_c = c (dot(x)\/2)^2 = c/4 dot(x)^2
$
$
  m^* = m_1 + m_2/3, quad c^* = c/4, quad k^* = k_1 + k_2/4 \
  m^* dot.double(x) + c^* dot(x) + k^* x = 0
$

*3a) Eigenkreisfrequenz:*
$
  omega_0 = sqrt(k^*\/m^*) = sqrt((k_1 + k_2\/4)/(m_1 + m_2\/3)) = sqrt((12 k_1 + 3 k_2)/(12 m_1 + 4 m_2))
$

*3b) Anfangswerte* ($c = 0$): $x = C cos omega_0 t + D sin omega_0 t$,
$dot(x) = -C omega_0 sin omega_0 t + D omega_0 cos omega_0 t$:
$
  x(0) = C = x_0, quad dot(x)(0) = D omega_0 = v_0 quad arrow.r.double quad D = v_0\/omega_0
$

// ---------------------------------------------------------------------------
== Hydrodynamik

Alle Beispiele sind stationär, reibungsfrei und inkompressibel. Die BERNOULLI-Gleichung mit
Turbine lautet
$ p_i + rho g z_i + rho/2 v_i^2 = p_j + rho g z_j + rho/2 v_j^2 + L\/Q $
Dabei ist $L$ die abgeführte Leistung und $Q = v A$ der Volumenstrom. Der Term $L\/Q$ steht
nur für Strecken über die Turbine.

=== Bsp. HD1: Abfluss mit Turbine auf eine Platte

#angabe[
  Hochbehälter (Spiegel $0$, $p_0$, $H = "konst."$), Turbine zwischen $1$ und $2$
  (Höhenunterschied $approx 0$), Leistungsabfuhr $L$, Austritt $3$ mit $A_E$ auf eine
  raumfeste Platte. $A_1 = A_2 = A$. $z_0 - z_1 = H + a$, $z_1 - z_3 = a + b$.
  *Gesucht:* $v_3$, $v_1$, $v_2$, $p_1$, $p_2$ (Überdrücke), $bold(F)_W$.
  #fig("HD1", w: 50%)
]

*1) Bestimmungsgleichung* (BERNOULLI $0 arrow.r 3$, $v_0 = 0$, $p_3 = p_0$,
$z_0 - z_3 = H + 2a + b$, $Q = v_3 A_E$):
$
  p_0 + rho g (H + 2a + b) = p_0 + rho/2 v_3^2 + L/(v_3 A_E)
$
Mit $v_3 \/ rho$ multiplizieren:
$ v_3^3/2 - g (2a + b + H) v_3 + L/(rho A_E) = 0 $

*2) Geschwindigkeiten* (Kontinuität $v_1 A = v_2 A = v_3 A_E$):
$ v_1 = v_2 = v_3 A_E/A $

*3) Überdrücke:* BERNOULLI $0 arrow.r 1$ mit $z_0 - z_1 = H + a$:
$
  p_0 + rho g (H + a) = p_1 + rho/2 v_1^2 quad arrow.r.double quad
  p_1 - p_0 = rho g (H + a) - rho/2 v_3^2 A_E^2/A^2
$
BERNOULLI $1 arrow.r 2$ über die Turbine ($z_1 = z_2$, $v_1 = v_2$):
$ p_2 = p_1 - L/(v_3 A_E) $

*4) Kraft auf die Platte:* Der Strahl trifft senkrecht auf die Platte ($x$ in
Strahlrichtung). Er verliert den ganzen Impulsstrom in $x$ und wird seitlich abgelenkt. Der
Druck ist überall $p_0$, es gibt also keinen Überdruckanteil:
$ F_(W,x) = rho v_3^2 A_E, quad F_(W,y) = 0 $

=== Bsp. HD2: Abfluss mit Turbine, Wasserschloss und Wand

#angabe[
  $rho = 1000 "kg/m"^3$, $g = 10 "m/s"^2$, $Delta p = p^* - p_0 = 20 "kN/m"^2$,
  $H = 15 "m"$, $v_6 = 10 "m/s"$. $A_1 = A_2 = 1 "m"^2$,
  $A_3 = A_4 = A_5 = 2 "m"^2$, $A_6 = 1.5 "m"^2$. Freistrahl auf eine starre Wand.
  *Gesucht:* $L$, $v_2$, $v_4$, $p_2$, $p_4$, $h$, $F_(W,x)$.
  #fig("HD2", w: 90%)
]

*Volumenstrom:* $Q = v_6 A_6 = 10 dot 1.5 = 15 "m"^3"/s"$.

*2) Geschwindigkeiten:* $v = Q\/A$:
$ v_2 = 15\/1 = 15 "m/s", quad v_4 = 15\/2 = 7.5 "m/s" $

*1) Leistungsabfuhr* (BERNOULLI $0 arrow.r 6$, $v_0 = 0$, $p_6 = p_0$, $z_0 - z_6 = H$):
$
  L = Q (Delta p + rho g H - rho/2 v_6^2)
  = 15 (20 + 150 - 50) "kN/m"^2 dot "m"^3"/s" = 1800 "kNm/s"
$
mit $rho g H = 1000 dot 10 dot 15 = 150 "kN/m"^2$ und $rho v_6^2\/2 = 50 "kN/m"^2$.

*3) Überdrücke:* Vor der Turbine ($0 arrow.r 2$, $z_2 = z_6$):
$
  p_2 - p_0 = Delta p + rho g H - rho/2 v_2^2 = 20 + 150 - 112.5 = 57.5 "kN/m"^2
$
Nach der Turbine ($4 arrow.r 6$, kein $L$):
$
  p_4 - p_0 = rho/2 (v_6^2 - v_4^2) = 500 dot (100 - 56.25)/1000 = 21.88 "kN/m"^2
$

*4) Wasserschloss:* Hydrostatik im Steigrohr: $p_4 - p_0 = rho g h$:
$ h = 21.875/10 = 2.19 "m" $

*5) Kraft auf die Wand:* Der Strahl verliert seinen Impulsstrom in $x$:
$ F_(W,x) = rho v_6^2 A_6 = 1000 dot 10^2 dot 1.5 = 150 "kN" $

=== Bsp. HD3: Abfluss aus geschlossenem Behälter mit Krümmer

#angabe[
  Behälter mit Überdruck ($p^* > p_0$, $H = "konst."$). Krümmer $1 - 2$ (Viertelkreis),
  Turbine mit $L$, Austritt $3$ mit $p_3 = p_0$. $z_0 - z_1 = H$,
  $z_0 - z_2 = H + a$, $z_0 - z_3 = H + a + b$. Strömung in $1$ in $x$-Richtung,
  in $2$ in $-z$-Richtung.
  *Gesucht:* $v_3$, $v_1$, $v_2$, $p_1$, $p_2$ (absolut), Kraft auf das Rohrstück $1 - 2$
  ohne Flüssigkeitsgewicht.
  #fig("HD3", w: 55%)
]

*1) Bestimmungsgleichung* (BERNOULLI $0 arrow.r 3$, $v_0 = 0$):
$
  p^* + rho g (H + a + b) = p_0 + rho/2 v_3^2 + L/(v_3 A_3)
$
Mit $v_3\/rho$ multiplizieren:
$ v_3^3/2 - [(p^* - p_0)/rho + g (a + b + H)] v_3 + L/(rho A_3) = 0 $

*2) Geschwindigkeiten:* $v_1 A_1 = v_2 A_2 = v_3 A_3$, also
$v_1 = v_3 A_3\/A_1$ und $v_2 = v_3 A_3\/A_2$.

*3) Drücke:* BERNOULLI $0 arrow.r 1$ und $0 arrow.r 2$ (ohne Turbine):
$
  p^* + rho g H = p_1 + rho/2 v_1^2 quad arrow.r.double quad
  p_1 = p^* + rho g H - rho/2 v_3^2 (A_3/A_1)^2 \
  p^* + rho g (H + a) = p_2 + rho/2 v_2^2 quad arrow.r.double quad
  p_2 = p^* + rho g (H + a) - rho/2 v_3^2 (A_3/A_2)^2
$

*4) Kraft auf den Krümmer:* Impulssatz in $x$ (Eintritt in $x$-Richtung, Austritt ohne
$x$-Anteil) und in $z$ (Eintritt ohne $z$-Anteil, Austritt in $-z$):
$
  x: quad -rho v_1^2 A_1 = p_1 A_1 + R_x quad arrow.r.double quad
  F_(W,x) = -R_x = rho v_1^2 A_1 + p_1 A_1 \
  z: quad -rho v_2^2 A_2 = p_2 A_2 + R_z quad arrow.r.double quad
  F_(W,z) = -R_z = rho v_2^2 A_2 + p_2 A_2
$
$R$ ist die Kraft der Wand auf die Flüssigkeit. Der Außendruck $p_0$ bleibt wie in der
Musterlösung unberücksichtigt. Mit Außendruck gilt $p_i arrow.r p_i - p_0$.

// ---------------------------------------------------------------------------
== Hydrostatik

=== Bsp. HS1: Behälterwand und Fachwerk

#angabe[
  Fachwerk $a - c$, Behälterwand $c - d - e - b$ (Wand $c d$ unter $45 degree$, $d e$
  horizontal, $e b$ vertikal). $a = 2 "m"$, Breite $b = 1 "m"$, $rho = 1000 "kg/m"^3$,
  $g = 10 "m/s"^2$, $F = 30 "kN"$ (vertikal in $T$, horizontal in $B$).
  Koordinaten: Ursprung $c$, $x$ nach rechts, $z$ nach unten.
  *Gesucht:* Teilresultierende und ihre Lage, $A_H$ und $S_2$ mit PvV.
  #fig("HS1", w: 80%)
]

*1) Teilresultierende:* Druck $p = rho g z$, am Boden $p_(max) = 1000 dot 10 dot 2 =
20 "kN/m"^2$. Die Kraft ist Druckfläche mal Breite:
$
  F_(c d) = (0 + 20)/2 dot a sqrt(2) dot b = 10 dot 2.83 dot 1 = 28.28 "kN" \
  F_(d e) = 20 dot a dot b = 20 dot 2 dot 1 = 40 "kN" \
  F_(e b) = 1/2 dot 20 dot a dot b = 20 "kN"
$

*2) Lage:* Bei dreieckiger Verteilung liegt die Resultierende bei $2\/3$ der Länge ab dem
Nulldruck, bei konstanter Verteilung in der Mitte:
$
  x_(c d) = 2/3 a = 1.33 "m", quad x_(d e) = (a + 2a)/2 = 3.00 "m", quad
  z_(e b) = 2/3 a = 1.33 "m"
$

*3) PvV.* Das Fachwerk (Scheibe F) ist in $a$ gelagert, die Behälterwand (Scheibe W) in
$b$. Beide sind in $c$ gelenkig verbunden. Die Kräfte stehen senkrecht auf die Wände:
$F_(c d)$ hat die Komponenten $(-20, 20)$ in $(x, z)$-Richtung, $F_(d e)$ wirkt nach
unten und $F_(e b)$ nach rechts. Das Moment der Wasserkräfte um $b$ (Drehsinn: Gegenuhrzeigersinn,
mit $y$ nach oben) mit den Hebelarmen aus Teil 2:
$
  M_b = 20 (4 - 1.33) - 20 dot 1.33 + 40 (4 - 3) + 20 dot 1.33 \
  = 53.33 - 26.67 + 40 + 26.67 = 93.33 "kNm"
$

*$A_H$:* Ohne horizontale Lagerung in $a$ liegt der Pol von F auf der Vertikalen durch $a$
und auf der Geraden $b c$ (Wasserspiegel), also $3a$ links von $c$ in Höhe von $c$. W dreht um
$b$ ($2a$ von $c$ entfernt). Die Vertikalverschiebung in $c$ gibt
$3a delta phi_F = -2a delta phi_W$, also $delta phi_W = -3\/2 delta phi_F$. Der Punkt $a$ liegt
$a$ unter dem Pol und wandert $a delta phi_F$ nach rechts. Die beiden Kräfte $F$ am Fachwerk
leisten $-F a delta phi_F$ und $+F a delta phi_F$ und heben sich auf:
$
  A_H a delta phi_F + M_b delta phi_W = 0 quad arrow.r.double quad
  A_H = 3/2 M_b/a = 3/2 dot 93.33/2 = 70.00 "kN"
$

*$S_2$:* Ohne Stab 2 bilden die Stäbe 1, 3, 4 die Scheibe $T B c$. Ihre Pollinien (Stab 5
und die Gerade $b c$) sind beide horizontal. Die Scheibe verschiebt sich vertikal um
$delta v$ (nach oben). W dreht um $b$ mit $delta phi_W = -delta v\/(2a)$. Stab 2 (Richtung
$45 degree$) längt sich um $delta v\/sqrt(2)$. Die horizontale Kraft $F$ leistet keine Arbeit:
$
  -F delta v + M_b delta phi_W - S_2 delta v/sqrt(2) = 0 \
  arrow.r.double quad
  S_2 = -sqrt(2) (F + M_b/(2a)) = -sqrt(2) (30 + 23.33) = -75.42 "kN"
$

=== Bsp. HS2: Behälter mit Kreisbogen

#angabe[
  Wände $a b$ (unter $45 degree$), $b c$ (vertikal) und $c d$ (Viertelkreis mit Radius $a$,
  Mittelpunkt im Wasserspiegel über $c$), Wände durch Gelenke in $b$, $c$ und $d$
  verbunden, $a$ eingespannt. Breite $b$. Wassertiefen: $d$: $0$, $c$: $a$, $b$: $2a$,
  $a$: $3a$. $D_H$ zeigt nach links, $D_V$ nach unten.
  *Gesucht:* Druckverlauf, Teilresultierende und Lage, $D_H$ und $D_V$ mit PvV.
  #fig("HS2", w: 40%)
]

*1) Überdruck* $p = rho g z$: $p_d = 0$, $p_c = rho g a$, $p_b = 2 rho g a$, $p_a = 3 rho g a$.

*2) Teilresultierende* (Mittelwert des Drucks mal Fläche):
$
  F_(a b) = (2 + 3)/2 rho g a dot a sqrt(2) b = (5 sqrt(2))/2 rho g a^2 b, quad
  F_(b c) = (1 + 2)/2 rho g a dot a b = 3/2 rho g a^2 b \
  F_(c d, H) = (0 + 1)/2 rho g a dot a b = 1/2 rho g a^2 b, quad
  F_(c d, V) = rho g dot (pi a^2)/4 b = pi/4 rho g a^2 b
$
Beim Kreisbogen ist $F_(c d,H)$ die Kraft auf die Vertikalprojektion und $F_(c d,V)$ das
Gewicht der Flüssigkeit über dem Bogen (Viertelkreisfläche).

*3) Lage:* Bei trapezförmiger Verteilung (Werte $p_1$, $p_2$ auf der Länge $L$) liegt die
Resultierende im Abstand $L (p_1 + 2 p_2)\/(3 (p_1 + p_2))$ vom Ende mit $p_1$:
$
  a b: quad 2a + 8/15 a = 38/15 a "Tiefe," quad
  y_(a b) = sqrt(2) dot 38/15 a "(entlang der Wand)" \
  b c: quad z_(b c) = a + a (1 + 2 dot 2)/(3 (1 + 2)) = a + 5/9 a = 14/9 a \
  c d: quad "Wirkungslinie durch den Mittelpunkt," quad
  tan alpha = F_(c d,V)/F_(c d,H) = pi/2 arrow.r.double alpha = 57.52 degree
$
(Alle Druckkräfte auf den Kreisbogen sind radial.)

*4) $D_H$ (PvV):* Ohne die horizontale Lagerung in $d$ bleibt $a b$ in Ruhe, $b c$ dreht um
$b$. Der Pol von $c d$ liegt auf der Vertikalen durch $d$ und auf der Geraden $b c$. Beide
sind parallel, $c d$ verschiebt sich also horizontal um $delta$. $b c$ dreht um
$delta phi = -delta\/a$. Die Resultierende $F_(b c)$ in der Höhe $4a\/9$ über $b$
(Tiefe $14 a\/9$) wandert $4 delta\/9$ nach rechts:
$
  F_(c d,H) delta + F_(b c) dot 4/9 delta - D_H delta = 0 quad arrow.r.double quad
  D_H = (1/2 + 3/2 dot 4/9) rho g a^2 b = 7/6 rho g a^2 b
$

*$D_V$ (PvV):* Ohne die vertikale Lagerung in $d$ liegt der Pol von $c d$ auf der Horizontalen
durch $d$ und auf $b c$, also im Kreismittelpunkt $O$. $c d$ dreht um $O$ mit $delta phi$,
$b c$ mit $-delta phi$ um $b$. Die radialen Druckkräfte auf $c d$ leisten keine Arbeit. $d$
wandert $a delta phi$ nach oben, $F_(b c)$ wandert $4a delta phi\/9$ nach rechts:
$
  F_(b c) dot (4 a)/9 delta phi - D_V a delta phi = 0 quad arrow.r.double quad
  D_V = 3/2 dot 4/9 rho g a^2 b = 2/3 rho g a^2 b
$

// ---------------------------------------------------------------------------
== Stoßproblematik

=== Bsp. S1: U-Profil und Punktmasse

#angabe[
  Starres U-Profil: Boden $m_1 = 2m$ ($l_1 = 2l$), zwei Wände $m_2 = m$ ($l_2 = l$), in $a$
  gelagert, Feder $k$ am linken Ende. Punktmasse $M$ trifft mit $v_M$ die rechte Wand in der
  Höhe $l$ über $a$.
  *Gesucht:* $Theta_(a,z z)$, Geschwindigkeiten nach dem elastischen Stoß, Bewegungsgleichung,
  $phi(t)$, $phi_u$.
  #fig("S1", w: 55%)
]

*1) Massenträgheitsmoment um $a$* (Stab: $m L^2\/3$ um das Ende, Steiner-Anteil $m d^2$):
$
  Theta_(a,z z) = underbrace(2m (2l)^2/3, "Boden")
  + underbrace(m l^2/12 + m ((2l)^2 + (l\/2)^2), "linke Wand")
  + underbrace(m l^2/3, "rechte Wand")
  = (8/3 + 13/3 + 1/3) m l^2 = 22/3 m l^2
$

*2) Stoß:* Drallsatz um $a$ (der Stoß ist impulsiv, die Feder spielt keine Rolle) und
Stoßzahl $e = 1$:
$
  M v_M l = M v'_M l + Theta dot(phi)', quad
  l dot(phi)' - v'_M = v_M
$
Aus der zweiten Gleichung $dot(phi)' = (v_M + v'_M)\/l$. Einsetzen in die erste:
$
  v'_M = (M l^2 - Theta)/(M l^2 + Theta) v_M = (3M - 22m)/(3M + 22m) v_M, quad
  dot(phi)' = (v_M + v'_M)/l = (6M)/(3M + 22m) v_M/l
$

*3) Bewegungsgleichung* (Drallsatz um $a$, Federarm $2l$):
$
  22/3 m l^2 dot.double(phi) + k (2l)^2 phi = 0 quad arrow.r.double quad 22/3 m dot.double(phi) + 4 k phi = 0
$

*4) Anfangswertproblem:* $omega_0 = sqrt(4k\/(22\/3 m)) = sqrt(6k\/(11 m))$,
$phi(0) = 0$, $dot(phi)(0) = dot(phi)'$:
$ phi(t) = dot(phi)'/omega_0 sin omega_0 t $

*5) Umkehrlage* (Energiesatz, kinetische Energie nach dem Stoß = Federenergie):
$
  1/2 Theta dot(phi)'^2 = 1/2 k (2l)^2 phi_u^2 quad arrow.r.double quad
  phi_u = dot(phi)' sqrt(Theta/(4 k l^2)) = dot(phi)'/omega_0
$

=== Bsp. S2: Fallende Masse auf Balken mit Feder

#angabe[
  Starrer Balken (Masse $2m$, Länge $2l$) in der Mitte gelagert, Feder $k$ am linken Ende.
  Punktmasse $M$ fällt aus der Höhe $h$ mit $v_0$ auf das rechte Ende (Hebelarm $l$).
  *Gesucht:* $v_1$ vor dem Stoß, $v'_1$ und $dot(phi)'$ nach dem unelastischen und
  elastischen Stoß, $phi_u$ nach dem elastischen Stoß.
  #fig("S2", w: 45%)
]

*1) Geschwindigkeit vor dem Stoß* (Energiesatz): $1/2 M v_1^2 = 1/2 M v_0^2 + M g h$, also
$v_1 = sqrt(v_0^2 + 2 g h)$.

*Ersatzmasse:* Trägheitsmoment um die Mitte $Theta = (2m)(2l)^2\/12 = 2/3 m l^2$, reduziert
auf den Stoßpunkt:
$ m^* = Theta/l^2 = 2/3 m, quad mu = M/m^* = (3 M)/(2 m) $

*2a) Vollkommen unelastisch* (gemeinsame Geschwindigkeit am Stoßpunkt, Drall um die Mitte):
$
  M v_1 l = (M l^2 + Theta) dot(phi)' quad arrow.r.double quad
  dot(phi)' = (M v_1 l)/(M l^2 + 2/3 m l^2) = (3 M)/(2m + 3M) v_1/l, quad
  v'_1 = l dot(phi)' = (3 M)/(2m + 3M) v_1
$

*2b) Vollkommen elastisch* (Stoßzahl $e = 1$):
$
  M v_1 l = M v'_1 l + Theta dot(phi)', quad l dot(phi)' - v'_1 = v_1 \
  v'_1 = (M - m^*)/(M + m^*) v_1 = (3M - 2m)/(3M + 2m) v_1, quad
  dot(phi)' = (v_1 + v'_1)/l = (6 M)/(2m + 3M) v_1/l
$

*3) Umkehrlage:* Die Feder wirkt mit dem Arm $l$: $omega_0^2 = k l^2\/Theta = k\/m^*$.
Energiesatz $1/2 Theta dot(phi)'^2 = 1/2 k l^2 phi_u^2$:
$ phi_u = dot(phi)' sqrt(Theta/(k l^2)) = sqrt((m^*)/k) dot(phi)' $
