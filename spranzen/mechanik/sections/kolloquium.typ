/*
 * Copyright (C) 2026 npikall.
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the MIT License; see the LICENSE file for details.
 */

#import "@local/spranzen:0.1.0": *
#import "@preview/cetz:0.5.2"

#let angabe(title, body) = gc.example(title: title, body)

// ---------------------------------------------------------------------------
// Zeichenhilfen (Einheit: l)
#let pole(pt, lbl, dx: 0.3, dy: 0.3) = {
  cetz.draw.circle(pt, radius: 0.07, fill: red, stroke: none)
  cetz.draw.content((pt.at(0) + dx, pt.at(1) + dy), lbl)
}

#let guide(p, q) = cetz.draw.line(p, q, stroke: (
  dash: "dashed",
  paint: gray,
  thickness: 0.7pt,
))

#let hatch(x, y0, y1, dir: -1) = {
  cetz.draw.line((x, y0), (x, y1), stroke: 1pt)
  let n = calc.floor((y1 - y0) / 0.2)
  for i in range(n + 1) {
    let y = y0 + i * 0.2
    cetz.draw.line((x, y), (x + dir * 0.15, y - 0.15), stroke: 0.5pt)
  }
}

#let tragwerk(loads: false, letters: false, extra: () => ()) = cetz.canvas(
  length: 1.05cm,
  {
    import cetz.draw: *
    let bar = 1.6pt

    arc((2, 2), start: 0deg, stop: 270deg, radius: 1, stroke: bar)
    for (p, q) in (
      ((2, 2), (3, 2)),
      ((3, 2), (4, 2)),
      ((2, 2), (3, 1)),
      ((3, 1), (3, 2)),
      ((3, 1), (4, 2)),
      ((3, 2), (4, 3)),
    ) {
      line(p, q, stroke: 1pt)
    }
    line((4, 3), (4, 0), stroke: bar)
    for p in ((2, 2), (3, 2), (3, 1), (4, 2), (4, 3)) {
      circle(p, radius: 0.06, fill: white, stroke: 0.6pt)
    }

    line(
      (1, 1),
      (0.88, 0.78),
      (1.12, 0.78),
      close: true,
      fill: white,
      stroke: 0.8pt,
    )
    line((0.8, 0.78), (1.2, 0.78), stroke: 0.8pt)
    line(
      (4, 0),
      (3.88, -0.22),
      (4.12, -0.22),
      close: true,
      fill: white,
      stroke: 0.8pt,
    )
    line((3.8, -0.22), (4.2, -0.22), stroke: 0.8pt)

    if letters {
      content((0.75, 0.95), $a$)
      content((-0.22, 2), $b$)
      content((0.78, 3.22), $c$)
      content((2.05, 2.3), $d$)
      content((4.25, 3.15), $e$)
      content((4.27, 2.22), $f$)
      content((3.7, 0.15), $g$)
    }

    if loads {
      line(
        (1, 3.9),
        (1, 3.05),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((1.25, 3.65), $F_2$)
      line(
        (3, 0.2),
        (3, 0.92),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((3.28, 0.4), $F_1$)
      for y in (0.2, 0.6, 1.0, 1.4, 1.8) {
        line(
          (4.65, y),
          (4.07, y),
          mark: (end: "stealth", fill: black),
          stroke: 0.8pt,
        )
      }
      line((4.65, 0), (4.65, 2), stroke: 0.6pt)
      content((4.95, 1), $p$)
      line(
        (1.7, 1),
        (1.12, 1),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((1.95, 1.0), $A_H$)
      line(
        (1, 0.15),
        (1, 0.62),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((1.3, 0.3), $A_V$)
      line(
        (5.0, 0),
        (4.45, 0),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((5.3, 0.0), $G_H$)
      line(
        (4, -0.95),
        (4, -0.4),
        mark: (end: "stealth", fill: black),
        stroke: 0.9pt,
      )
      content((4.3, -0.7), $G_V$)

      for x in (0, 1, 2, 3, 4) {
        line((x, -1.15), (x, -1.45), stroke: 0.5pt)
      }
      line((0, -1.3), (4, -1.3), stroke: 0.5pt)
      for x in (0.5, 1.5, 2.5, 3.5) {
        content((x, -1.6), $l$)
      }
      for y in (0, 1, 2, 3) {
        line((-0.85, y), (-0.55, y), stroke: 0.5pt)
      }
      line((-0.7, 0), (-0.7, 3), stroke: 0.5pt)
      for y in (0.5, 1.5, 2.5) {
        content((-1.0, y), $l$)
      }
    }

    extra()
  },
)

// ---------------------------------------------------------------------------
= Kolloquium 1 (24.04.2026)

Diese Seiten zeigen die Angabe des 1. Kolloquiums (Mechanik 1 UE) mit allen Rechenschritten.
Die Zahlenwerte stehen am Ende jedes Teils. Die Rechnung ist in Schritte gegliedert, die für
jede ähnliche Aufgabe gleich ablaufen.

// ---------------------------------------------------------------------------
== Aufgabe 1: PVV am ebenen Tragwerk

#angabe[Angabe][
  *Gegeben:* Ebenes Tragwerk aus drei Teilen:
  - einem Biegeträger als Dreiviertelkreis (Bereich $a - b - c - d$, Radius $l$),
  - einem idealen Fachwerk,
  - einem Biegeträger (Bereich $e - f - g$).

  Lasten: $F_1 = 10 "kN"$, $F_2 = 25 "kN"$, $p = 4 "kN/m"$. Abmessung: $l = 2 "m"$.

  *Gesucht:* Mit dem Prinzip der virtuellen Verschiebungen (PVV) die Größen $A_H$, $M_f$
  und $V_b$:
  + Polpläne mit Hauptpolen, Nebenpolen und Verschiebungsplänen
  + Arbeitsgleichungen
  + Werte für $A_H$, $M_f$ und $V_b$
]

#figure(
  tragwerk(loads: true, letters: true),
  caption: [System von Aufgabe 1. Der Kreisbogen hat den Mittelpunkt bei $(l, 2l)$.
    Die Streckenlast wirkt auf $f - g$.],
)

=== Vorbereitung (gilt für alle drei Teile)

*Koordinaten.* Alle Punkte stehen in Einheiten von $l$. Der Ursprung liegt links unten
(unter $b$, auf Höhe von $g$):
$
  a = (1, 1), quad b = (0, 2), quad c = (1, 3), quad d = (2, 2), quad
  f = (4, 2), quad e = (4, 3), quad g = (4, 0)
$

*Ersatzlast.* Die Streckenlast wirkt auf $f - g$ mit der Länge $2 l = 4 "m"$:
$ R_p = p dot 2 l = 4 dot 4 = 16 "kN" $
Sie greift in der Mitte von $f - g$ an, also *eine Länge $l$ über $g$*, und zeigt nach links.

#gc.tip(title: [Rezept für jede PVV-Aufgabe])[
  + *Bindung lösen.* Die gesuchte Kraftgröße freischneiden und als äußere Last antragen.
    Das System wird einfach verschieblich ($f = 1$).
  + *Polplan zeichnen.* Scheiben nummerieren, Hauptpole $P_(i F)$ in den Lagern und
    Nebenpole $N_(i j)$ in den Gelenken suchen. Die Pole $P_(i F)$, $N_(i j)$, $P_(j F)$
    liegen auf einer Geraden.
  + *Winkelbeziehungen.* Ein Gelenkpunkt gehört zu zwei Scheiben. Seine Verschiebung ist
    für beide gleich: $r_i delta phi_i = r_j delta phi_j$.
  + *Arbeitsgleichung.* Jede Kraft mal ihre Verschiebung in Kraftrichtung. Die Summe ist null:
    $delta A = 0$.
  + *Auflösen.* Alle Winkel auf einen Winkel zurückführen, kürzen, nach der Unbekannten lösen.
]

*Regel für die Verschiebungen.* Ein Punkt im Abstand $r$ vom Pol bewegt sich um
$delta w = r delta phi$ senkrecht zum Polstrahl. Daraus folgt:
- *vertikale* Verschiebung = *horizontaler* Abstand zum Pol $times delta phi$,
- *horizontale* Verschiebung = *vertikaler* Abstand zum Pol $times delta phi$,
- Ein Punkt im Pol bewegt sich nicht. Seine Kraft leistet keine Arbeit.

*Vorzeichen.* Die Arbeit einer Kraft ist positiv, wenn Kraft und Verschiebung in die
gleiche Richtung zeigen. Ein positives Ergebnis heißt: Die Kraft wirkt wie angenommen.

// ---------------------------------------------------------------------------
=== Teil 1: Auflagerkraft $A_H$

*Schritt 1 – Bindung lösen.* Das Lager $a$ wird horizontal verschieblich. $A_H$ wird als
äußere Kraft nach links angetragen. Das Lager hält nur noch vertikal ($A_V$).

*Schritt 2 – Polplan.* Es gibt zwei Scheiben:
- Scheibe I: der Kreisbogen $a - b - c - d$,
- Scheibe II: Fachwerk mit Träger $e - f - g$ (starr verbunden, gelagert in $g$).

Die Pole liegen so:
- $P_(2 F) = g$, weil das Festlager $g$ keine Verschiebung zulässt.
- $N_(12) = d$, weil dort die Scheiben gelenkig verbunden sind.
- Das Lager $a$ kann nur horizontal wandern. Der Pol $P_(1 F)$ liegt daher auf der *Senkrechten
  durch $a$* ($x = l$).
- $P_(1 F)$, $N_(12)$, $P_(2 F)$ liegen auf einer Geraden. Die Gerade $g - d$ hat die Gleichung
  $y = 4 l - x$. Der Schnitt mit $x = l$ ergibt $P_(1 F) = (l, 3 l) = c$.

#figure(
  tragwerk(extra: () => {
    guide((4, 0), (0.6, 3.4))
    guide((1, 0.5), (1, 3.6))
    pole((1, 3), $P_(1 F)$, dx: -0.6, dy: 0.25)
    pole((4, 0), $P_(2 F)$, dx: 0.6, dy: 0.2)
    pole((2, 2), $N_(12)$, dx: 0.4, dy: 0.35)
    cetz.draw.content((0.45, 2), text(blue)[I])
    cetz.draw.content((3.35, 2.45), text(blue)[II])
  }),
  caption: [Polplan für $A_H$. Die gestrichelten Linien sind die Ortslinien der Pole.],
)

*Schritt 3 – Winkelbeziehung.* Der Punkt $d$ liegt in beiden Scheiben. Er hat von
$P_(1 F)$ den Abstand $sqrt(2) l$ und von $P_(2 F)$ den Abstand $2 sqrt(2) l$:
$
  sqrt(2) l dot delta phi_1 = 2 sqrt(2) l dot delta phi_2
  quad arrow.r.double quad delta phi_1 = 2 delta phi_2
$
*Drehsinn.* Wir lassen $d$ nach links unten wandern. Dann dreht Scheibe II (um $g$, $d$ liegt
links oben davon) gegen den Uhrzeigersinn. Scheibe I (um $c$, $d$ liegt rechts unten davon)
dreht im Uhrzeigersinn.

*Schritt 4 – Verschiebungen der Lastpunkte.*
#table(
  columns: (auto, auto, auto),
  align: (left, left, left),
  table.header[*Kraft*][*Abstand zum Pol*][*Verschiebung in Kraftrichtung*],
  [$F_2$ in $c$], [$c = P_(1 F)$], [$0$],
  [$F_1$ in $n = (3 l, l)$],
  [horizontal $l$ zu $g$],
  [$l delta phi_2$ nach *unten*, also gegen $F_1$],

  [$R_p$ bei Höhe $l$],
  [vertikal $l$ zu $g$],
  [$l delta phi_2$ nach links, also mit $R_p$],

  [$A_H$ in $a$],
  [vertikal $2 l$ zu $P_(1 F)$],
  [$2 l delta phi_1$ nach links, also mit $A_H$],
)

*Schritt 5 – Arbeitsgleichung und Lösung.*
$
  delta A = F_2 dot 0 dot delta phi_1 - F_1 l delta phi_2 + R_p l delta phi_2
  + A_H dot 2 l delta phi_1 = 0
$
Mit $delta phi_1 = 2 delta phi_2$ und Kürzen durch $l delta phi_2 != 0$:
$
  -F_1 + R_p + 4 A_H = 0
  quad arrow.r.double quad
  A_H = (F_1 - R_p)/4 = (10 - 16)/4 = -1.5 "kN"
$
Das Minus heißt: $A_H$ zeigt nach *rechts*.

// ---------------------------------------------------------------------------
=== Teil 2: Biegemoment $M_f$

*Schritt 1 – Bindung lösen.* In $f$ wird ein Momentengelenk eingebaut. Die beiden
Trägerteile können sich dort verdrehen. $M_f$ wird als Momentenpaar auf beide Seiten
angetragen.

*Schritt 2 – Polplan.* Es gibt drei Scheiben:
- Scheibe I: Kreisbogen,
- Scheibe II: Fachwerk mit dem Stab $e - f$,
- Scheibe III: Träger $f - g$.

Die Pole liegen so:
- $P_(1 F) = a$ und $P_(3 F) = g$ (Festlager).
- $N_(12) = d$ und $N_(23) = f$ (Gelenke).
- $P_(2 F)$ liegt auf der Geraden $P_(1 F) - N_(12)$ (das ist $a - d$ mit $y = x$) und auf der
  Geraden $P_(3 F) - N_(23)$ (das ist $g - f$ mit $x = 4 l$). Der Schnitt ist
  $P_(2 F) = (4 l, 4 l)$, also *über $e$*.

#figure(
  tragwerk(extra: () => {
    guide((1, 1), (4, 4))
    guide((4, 0), (4, 4.3))
    pole((1, 1), $P_(1 F)$, dx: -0.6, dy: -0.25)
    pole((4, 0), $P_(3 F)$, dx: 0.6, dy: 0.2)
    pole((2, 2), $N_(12)$, dx: -0.45, dy: 0.35)
    pole((4, 2), $N_(23)$, dx: 0.6, dy: 0.0)
    pole((4, 4), $P_(2 F)$, dx: 0.6, dy: 0.0)
    cetz.draw.content((0.45, 2), text(blue)[I])
    cetz.draw.content((3.35, 2.45), text(blue)[II])
    cetz.draw.content((4.5, 1), text(blue)[III])
  }),
  caption: [Polplan für $M_f$. $P_(2 F)$ liegt außerhalb des Tragwerks.],
)

*Schritt 3 – Winkelbeziehungen.*
- Punkt $d$: Abstand zu $P_(1 F)$ ist $sqrt(2) l$, zu $P_(2 F)$ ist $2 sqrt(2) l$. Also
  $delta phi_1 = 2 delta phi_2$.
- Punkt $f$: Abstand zu $P_(2 F)$ ist $2 l$, zu $P_(3 F)$ ist $2 l$. Beide Verschiebungen sind
  horizontal. Also $delta phi_3 = delta phi_2$.

*Drehsinn.* Scheibe II dreht im Uhrzeigersinn. Dann bewegt sich $d$ nach links oben. Scheibe I
dreht gegen den Uhrzeigersinn. $f$ bewegt sich nach links. Scheibe III dreht deshalb auch
gegen den Uhrzeigersinn.

Scheibe II und III drehen gegensinnig. Die *Relativverdrehung* im Gelenk $f$ ist daher
$delta phi_2 + delta phi_3$ (die Beträge addieren sich).

*Schritt 4 – Verschiebungen der Lastpunkte.*
#table(
  columns: (auto, auto, auto),
  align: (left, left, left),
  table.header[*Kraft*][*Abstand zum Pol*][*Verschiebung in Kraftrichtung*],
  [$F_2$ in $c$],
  [$c$ liegt senkrecht über $P_(1 F)$],
  [$0$ ($c$ bewegt sich nur horizontal)],

  [$F_1$ in $n$],
  [horizontal $l$ zu $P_(2 F)$],
  [$l delta phi_2$ nach *oben*, also mit $F_1$],

  [$R_p$ bei Höhe $l$],
  [vertikal $l$ zu $P_(3 F)$],
  [$l delta phi_3$ nach links, also mit $R_p$],

  [$M_f$ in $f$], [—], [Relativverdrehung $delta phi_2 + delta phi_3$],
)
$M_f$ nehmen wir so an, dass es der Relativverdrehung entgegenwirkt. Es leistet dann
negative Arbeit.

*Schritt 5 – Arbeitsgleichung und Lösung.*
$
  delta A = F_2 dot 0 + F_1 l delta phi_2 + R_p l delta phi_3
  - M_f (delta phi_2 + delta phi_3) = 0
$
Mit $delta phi_3 = delta phi_2$ und Kürzen durch $delta phi_2 != 0$:
$
  F_1 l + R_p l - 2 M_f = 0
  quad arrow.r.double quad
  M_f = (F_1 + R_p)/2 dot l = (10 + 16)/2 dot 2 = 26 "kNm"
$

// ---------------------------------------------------------------------------
=== Teil 3: Querkraft $V_b$

*Schritt 1 – Bindung lösen.* In $b$ wird ein Querkraftgelenk (Parallelführung) eingebaut.
Die beiden Teile können sich nur *quer zur Trägerachse* gegeneinander verschieben. Eine
Relativverdrehung und eine Verschiebung in Achsrichtung sind gesperrt. Die Achse ist in $b$
senkrecht. Deshalb ist $V_b$ eine *horizontale* Kraft. Sie wird als Kräftepaar angetragen.

*Schritt 2 – Polplan.* Es gibt drei Scheiben:
- Scheibe I: unterer Bogen $a - b$,
- Scheibe II: oberer Bogen $b - c - d$,
- Scheibe III: Fachwerk mit Träger $e - f - g$.

Die Pole liegen so:
- $P_(1 F) = a$ und $P_(3 F) = g$.
- $N_(23) = d$.
- Die Parallelführung sperrt die Relativverdrehung. Der Nebenpol $N_(12)$ liegt deshalb im
  *Unendlichen* (senkrecht zur Relativverschiebung, also in vertikaler Richtung).
- $P_(2 F)$ liegt auf der Geraden durch $P_(1 F)$ und $N_(12)$. Das ist die Senkrechte durch
  $a$ ($x = l$). Außerdem liegt $P_(2 F)$ auf $P_(3 F) - N_(23)$, also auf $y = 4 l - x$.
  Der Schnitt ist $P_(2 F) = (l, 3 l) = c$.

#figure(
  tragwerk(extra: () => {
    guide((1, 0.5), (1, 3.6))
    guide((4, 0), (0.6, 3.4))
    pole((1, 1), $P_(1 F)$, dx: -0.6, dy: -0.25)
    pole((1, 3), $P_(2 F)$, dx: -0.6, dy: 0.25)
    pole((4, 0), $P_(3 F)$, dx: 0.6, dy: 0.2)
    pole((2, 2), $N_(23)$, dx: 0.4, dy: 0.35)
    cetz.draw.content((-0.9, 2), $N_(12) arrow.r infinity$)
    cetz.draw.content((0.45, 1.5), text(blue)[I])
    cetz.draw.content((0.45, 2.6), text(blue)[II])
    cetz.draw.content((3.35, 2.45), text(blue)[III])
  }),
  caption: [Polplan für $V_b$. $N_(12)$ liegt im Unendlichen. $P_(2 F)$ fällt mit $c$ zusammen.],
)

*Schritt 3 – Winkelbeziehungen.*
- Parallelführung: Keine Relativverdrehung, also $delta phi_1 = delta phi_2$.
- Punkt $d$: Abstand zu $P_(2 F)$ ist $sqrt(2) l$, zu $P_(3 F)$ ist $2 sqrt(2) l$. Also
  $delta phi_2 = 2 delta phi_3$, das heißt $delta phi_3 = 1/2 delta phi_2$.

*Drehsinn.* Scheibe I und II drehen im Uhrzeigersinn. Dann bewegt sich $d$ nach links unten.
Scheibe III (um $g$, $d$ liegt links oben davon) dreht gegen den Uhrzeigersinn.

*Schritt 4 – Verschiebungen der Lastpunkte.*
#table(
  columns: (auto, auto, auto),
  align: (left, left, left),
  table.header[*Kraft*][*Abstand zum Pol*][*Verschiebung in Kraftrichtung*],
  [$F_2$ in $c$], [$c = P_(2 F)$], [$0$],
  [$F_1$ in $n$],
  [horizontal $l$ zu $g$],
  [$l delta phi_3$ nach *unten*, also gegen $F_1$],

  [$R_p$ bei Höhe $l$],
  [vertikal $l$ zu $g$],
  [$l delta phi_3$ nach links, also mit $R_p$],

  [$V_b$ am Teil I], [vertikal $l$ zu $a$], [$l delta phi_1$ nach rechts],
  [$V_b$ am Teil II], [vertikal $l$ zu $c$], [$l delta phi_2$ nach links],
)
$V_b$ wirkt an beiden Seiten in Richtung der jeweiligen Verschiebung. Beide Kräfte leisten
positive Arbeit.

*Schritt 5 – Arbeitsgleichung und Lösung.*
$
  delta A = F_2 dot 0 - F_1 l delta phi_3 + R_p l delta phi_3
  + V_b l delta phi_1 + V_b l delta phi_2 = 0
$
Mit $delta phi_1 = delta phi_2$ und $delta phi_3 = 1/2 delta phi_2$, gekürzt durch
$l delta phi_2 != 0$:
$
  -F_1/2 + R_p/2 + 2 V_b = 0
  quad arrow.r.double quad
  V_b = (F_1 - R_p)/4 = (10 - 16)/4 = -1.5 "kN"
$

=== Ergebnis Aufgabe 1

#align(center, table(
  columns: 3,
  align: center,
  table.header[$A_H$][$M_f$][$V_b$],
  [$-1.5 "kN"$], [$+26 "kNm"$], [$-1.5 "kN"$],
))

*Typische Fehler:*
- $R_p$ mit der Länge $l$ statt $2 l$ berechnet. Richtig ist $R_p = p dot 2 l = 16 "kN"$.
- Winkelbeziehung aus den Abständen zu den falschen Polen aufgestellt.
- Relativverdrehung im Gelenk $f$ nur mit einem Winkel angesetzt. Beide Winkel zählen.

// ---------------------------------------------------------------------------
== Aufgabe 2: Biegelinie durch Integration

#angabe[Angabe][
  *Gegeben:* Biegeträger der Länge $l$ mit
  - Querkraftgelenk in $a$ (Parallelführung, keine Verdrehung, vertikal verschieblich),
  - Einspannung in $b$,
  - konstanter Biegesteifigkeit $E I$,
  - lokalem $(x, z)$-Koordinatensystem für $overline(a b)$ ($x$ nach rechts, $z$ nach unten).

  Belastung: linear verteilte Last $p(x)$ (null in $a$, $p_0$ in $b$) und Einzellast $F$ in $a$.

  *Gesucht:*
  + Biegelinie $w(x)$ im Bereich $a - b$ durch Integration der Belastungsfunktion:
    a) Belastungsfunktion $p(x)$, b) Randbedingungen, c) Integrationskonstanten,
    d) Funktion $w(x)$, e) Skizze der Biegelinie
  + Auflagerreaktionen: a) Einspannmoment $M_a$, b) vertikale Verschiebung $w_a$
]

#figure(
  cetz.canvas(length: 1cm, {
    import cetz.draw: *
    line((0, 0), (6, 0), stroke: 2pt)
    hatch(-0.2, -0.6, 0.6)
    hatch(6.2, -0.6, 0.6, dir: 1)
    line((0, 0.2), (6, 1.5), stroke: 0.8pt)
    line((6, 0.2), (6, 1.5), stroke: 0.8pt)
    for (x, h) in ((1.5, 0.52), (3, 0.78), (4.5, 1.04), (6, 1.3)) {
      line(
        (x, 0.2 + h),
        (x, 0.08),
        mark: (end: "stealth", fill: black),
        stroke: 0.8pt,
      )
    }
    line((0, 1.9), (0, 0.1), mark: (end: "stealth", fill: black), stroke: 1pt)
    content((-0.3, 1.5), $F$)
    content((3.0, 1.7), $p(x)$)
    content((6.4, 1.7), $p_0$)
    content((0.3, -0.3), $a$)
    content((5.7, -0.3), $b$)
    line(
      (0, -0.9),
      (6, -0.9),
      mark: (start: "stealth", end: "stealth", fill: black),
      stroke: 0.5pt,
    )
    content((3, -1.15), $l$)
    line(
      (0, -0.5),
      (1.3, -0.5),
      mark: (end: "stealth", fill: black),
      stroke: 0.5pt,
    )
    content((1.55, -0.5), $x$)
    line(
      (0, -0.5),
      (0, -1.6),
      mark: (end: "stealth", fill: black),
      stroke: 0.5pt,
    )
    content((0.25, -1.6), $z$)
  }),
  caption: [System von Aufgabe 2. $w$ zeigt nach unten (wie $z$).],
)

=== 1a) Belastungsfunktion

Die Last ist linear. Sie hat die Form $p(x) = k x$. Die Bedingungen
$p(0) = 0$ und $p(l) = p_0$ geben $k = p_0 \/ l$:
$ p(x) = p_0/l dot x $

=== 1b) Randbedingungen

Die Differentialgleichung hat die Ordnung 4. Es sind also *vier* Bedingungen nötig, zwei
an jedem Rand:

#table(
  columns: (auto, auto, 1fr),
  align: (left, left, left),
  table.header[*Rand*][*Bedingung*][*Begründung*],
  [$a$ ($x = 0$)], [$phi(0) = 0$], [Die Parallelführung sperrt die Verdrehung.],
  [$a$ ($x = 0$)],
  [$V(0) = -F$],
  [Das Gelenk überträgt keine andere Querkraft als $F$. Die
    Last $F$ nach unten ergibt negative Querkraft.],

  [$b$ ($x = l$)], [$w(l) = 0$], [Die Einspannung sperrt die Durchbiegung.],
  [$b$ ($x = l$)], [$phi(l) = 0$], [Die Einspannung sperrt die Verdrehung.],
)

=== 1c) Integration und Integrationskonstanten

*Vorzeichenkonvention:* $E I w^(upright(I V)) = p$, $E I w''' = -V$, $E I w'' = -M$,
$w' = phi$. Viermal integrieren:
$
  E I w'''' &= p_0/l x \
  E I w''' &= p_0/l x^2/2 + c_1 &&= -V(x) \
  E I w'' &= p_0/l x^3/6 + c_1 x + c_2 &&= -M(x) \
  E I w' &= p_0/l x^4/24 + c_1 x^2/2 + c_2 x + c_3 &&= E I phi(x) \
  E I w &= p_0/l x^5/120 + c_1 x^3/6 + c_2 x^2/2 + c_3 x + c_4
$
Die Konstanten folgen aus den Randbedingungen. Man löst sie *in dieser Reihenfolge*, weil
jede nur von den vorigen abhängt:

+ $phi(0) = 0$: Alle Terme mit $x$ fallen weg, es bleibt $c_3 = 0$.
+ $V(0) = -F$: Aus $E I w'''(0) = -V(0) = F$ folgt $c_1 = F$.
+ $phi(l) = 0$:
  $
    0 = p_0/l l^4/24 + F l^2/2 + c_2 l
    quad arrow.r.double quad
    c_2 = -(p_0 l^2)/24 - (F l)/2
  $
+ $w(l) = 0$: Einsetzen von $c_1$, $c_2$, $c_3$:
  $
    0 = (p_0 l^4)/120 + (F l^3)/6 - ((p_0 l^2)/24 + (F l)/2) l^2/2 + c_4
  $
  Nach $c_4$ auflösen, dabei $l^4$-Terme und $l^3$-Terme getrennt sammeln:
  $
    c_4 = p_0 l^4 (1/48 - 1/120) + F l^3 (1/4 - 1/6)
    = p_0 l^4 (5 - 2)/240 + F l^3 (3 - 2)/12
  $
  $
    c_4 = (p_0 l^4)/80 + (F l^3)/12
  $

=== 1d) Biegelinie

Die Konstanten in $E I w$ einsetzen und durch $E I$ teilen:
$
  w(x) = 1/(E I) [
    p_0/l x^5/120 + F x^3/6
    - ((p_0 l^2)/24 + (F l)/2) x^2/2
    + (p_0 l^4)/80 + (F l^3)/12
  ]
$

*Kontrolle:* $w(l) = 0$ und $w'(l) = 0$ einsetzen. Beide Werte müssen null sein.

=== 1e) Skizze der Biegelinie

Aus den Randbedingungen und dem Momentenverlauf folgt die Form:
- In $a$ und in $b$ ist die Tangente waagrecht ($phi = 0$).
- In $b$ ist $w = 0$. In $a$ ist $w$ positiv (nach unten), weil beide Lasten nach unten wirken.
- Das Moment wechselt das Vorzeichen: $M(0) > 0$, $M(l) = -(p_0 l^2)/8 - (F l)/2 < 0$. Die
  Krümmung $w'' = -M slash E I$ wechselt daher auch. Es gibt einen *Wendepunkt*. Die Kurve
  ist S-förmig.

#let w-hat(x, k) = (
  calc.pow(x, 5) / 120
    + k * calc.pow(x, 3) / 6
    - (1 / 24 + k / 2) * calc.pow(x, 2) / 2
    + 1 / 80
    + k / 12
)

#figure(
  {
    let xs = lq.linspace(0, 1, num: 101)
    lq.diagram(
      width: 7cm,
      height: 4cm,
      xlabel: $x \/ l$,
      ylabel: $w E I \/ (p_0 l^4)$,
      yaxis: (inverted: true),
      lq.plot(xs, xs.map(x => w-hat(x, 1)), mark: none, stroke: 1.2pt),
    )
  },
  caption: [Biegelinie für $F = p_0 l$ ($w$ nach unten positiv).],
)

=== 2a) Einspannmoment $M_a$

Das Moment in $a$ ist $M(0) = -E I w''(0) = -c_2$:
$ M_a = M(0) = (p_0 l^2)/24 + (F l)/2 $

*Kontrolle über den Momentenverlauf:*
$
  M(x) = -(p_0 x^3)/(6 l) - F x + (p_0 l^2)/24 + (F l)/2,
  quad M(l) = -(p_0 l^2)/8 - (F l)/2
$
Die Differenz $M(l) - M(0)$ muss gleich dem Integral der Querkraft sein:
$ M(l) - M(0) = integral_0^l V dif x = -(p_0 l^2)/6 - F l $
Beide Seiten ergeben $-(p_0 l^2)\/6 - F l$. #sym.checkmark

=== 2b) Vertikale Verschiebung $w_a$

Die Verschiebung in $a$ ist $w(0)$. Nur $c_4$ bleibt übrig, *geteilt durch $E I$*:
$ w_a = w(0) = c_4/(E I) = 1/(E I) ((p_0 l^4)/80 + (F l^3)/12) $

=== Ergebnis Aufgabe 2

#align(center, table(
  columns: 1,
  align: center,
  [$w(x) = 1/(E I) [p_0/l x^5/120 + F x^3/6
    - ((p_0 l^2)/24 + (F l)/2) x^2/2 + (p_0 l^4)/80 + (F l^3)/12]$],
))
#align(center, table(
  columns: 3,
  align: center,
  table.header[$p(x)$][$M_a$][$w_a$],
  [$p_0 / l dot x$],
  [$(p_0 l^2)/24 + (F l)/2$],
  [$1/(E I) ((p_0 l^4)/80 + (F l^3)/12)$],
))

*Typische Fehler:*
- Den Faktor $1 slash (E I)$ bei $w$ vergessen. Die Integration liefert zuerst $E I w$.
- Die Konstanten in der falschen Reihenfolge bestimmen. Mit $c_3$, $c_1$, $c_2$, $c_4$ ist jede
  Gleichung linear in genau einer Unbekannten.
- $V(0) = -F$ mit dem falschen Vorzeichen ansetzen. Prüfe immer, welche Konvention
  ($E I w''' = -V$) gilt.
