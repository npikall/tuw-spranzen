/*
 * Copyright (C) 2026 npikall.
 *
 * This is free software: you can redistribute it and/or modify
 * it under the terms of the MIT License; see the LICENSE file for details.
 */

#import "@local/spranzen:0.1.0": *
#import "@preview/cetz:0.5.2"

// ---------------------------------------------------------------------------
// Zeichenhilfen
#let dr = cetz.draw
#let scheibe-stroke = (paint: blue.darken(20%), thickness: 2.5pt)
#let thin = 1pt

#let pole(pt, lbl, dx: 0.3, dy: 0.3) = {
  dr.circle(pt, radius: 0.08, fill: red, stroke: none)
  dr.content((pt.at(0) + dx, pt.at(1) + dy), lbl)
}

#let guide(p, q) = dr.line(p, q, stroke: (
  dash: "dashed",
  paint: gray,
  thickness: 0.7pt,
))

#let pfeil(p, q, col: black) = dr.line(
  p,
  q,
  mark: (end: ">"),
  stroke: (paint: col, thickness: 1.2pt),
)

#let hinge(pt) = dr.circle(pt, radius: 0.1, fill: white, stroke: thin)

#let ground(x0, x1, y) = {
  dr.line((x0, y), (x1, y), stroke: thin)
  let n = calc.floor((x1 - x0) / 0.2)
  for i in range(n + 1) {
    let x = x0 + i * 0.2
    dr.line((x, y), (x - 0.15, y - 0.15), stroke: 0.5pt)
  }
}

#let wall(x, y0, y1) = {
  dr.line((x, y0), (x, y1), stroke: thin)
  let n = calc.floor((y1 - y0) / 0.2)
  for i in range(n + 1) {
    let y = y0 + i * 0.2
    dr.line((x, y), (x - 0.15, y - 0.15), stroke: 0.5pt)
  }
}

#let festlager(pt) = {
  let (x, y) = pt
  dr.line(
    (x - 0.25, y - 0.4),
    pt,
    (x + 0.25, y - 0.4),
    close: true,
    fill: white,
    stroke: thin,
  )
  ground(x - 0.4, x + 0.4, y - 0.4)
}

#let rollenlager(pt) = {
  let (x, y) = pt
  dr.line(
    (x - 0.25, y - 0.4),
    pt,
    (x + 0.25, y - 0.4),
    close: true,
    fill: white,
    stroke: thin,
  )
  dr.circle((x, y - 0.5), radius: 0.1, fill: white, stroke: thin)
  ground(x - 0.4, x + 0.4, y - 0.6)
}

// ---------------------------------------------------------------------------
= Polplan und kinematische Verschieblichkeit

Dieses Kapitel erklärt den Polplan. Es beantwortet vier Fragen:
+ Was ist ein Polplan?
+ Wozu braucht man ihn?
+ Welche Regeln gelten beim Zeichnen?
+ Wie erkennt man damit, ob ein Tragwerk verschieblich ist?

Grundlage ist das Video „Polplan zeichnen: Regeln und kinematische Verschieblichkeit“
(sechs Regeln, Zweck des Polplans, sieben Beispielsysteme). Das Kapitel folgt der Reihenfolge
des Videos und ergänzt sie durch das Vorgehen aus dem Skriptum. Das Video nennt die Pole
„Hauptpol 1“ und „Nebenpol 1,2“. Hier heißen sie $P_(1 F)$ und $N_(12)$.

// ---------------------------------------------------------------------------
== Was ist ein Polplan?

Ein Tragwerk besteht aus *Scheiben*. Eine Scheibe ist ein starrer Körper in der Ebene. Ihre
Teile sind fest miteinander verbunden. Sie können sich weder gegeneinander verschieben noch
verdrehen. Ein Balken, ein Rahmenteil oder ein Fachwerk kann eine Scheibe sein. Ein Gelenk
trennt zwei Scheiben, denn dort können sich die Stäbe gegeneinander verdrehen. Die Scheiben
sind durch Gelenke, Stäbe und Lager miteinander und mit der Erde verbunden.

Wir lösen eine Bindung (oder prüfen das System) und fragen: *Kann sich das Tragwerk
bewegen?* Jede ebene Bewegung einer Scheibe ist eine Drehung um einen Punkt, den *Pol*. Eine
Translation ist eine Drehung um einen Pol im Unendlichen.

Der *Polplan* ist die Zeichnung, in der alle Pole aller Scheiben stehen. Man zeichnet ihn
über die Lage der Lager und Gelenke und über wenige Regeln. Das Ergebnis zeigt, ob und wie
sich das Tragwerk bewegt.

#gc.tip(title: [Zwei Arten von Polen])[
  - *Hauptpol* $P_(i F)$ (auch $(i,0)$): Drehpunkt der Scheibe $i$ gegenüber der Erde $F$.
  - *Nebenpol* $N_(i j)$ (auch $(i,j)$): Drehpunkt der Scheibe $i$ gegenüber der Scheibe $j$.

  Die Erde zählt als eigene, unbewegliche Scheibe. Man nummeriert die beweglichen Scheiben
  mit I, II, III, ...
]

=== Eine Scheibe dreht um ihren Pol

Dreht sich eine Scheibe um den Pol $P$ um den kleinen Winkel $phi$, dann gilt für jeden
Punkt im Abstand $r$ vom Pol:
- Der Punkt bewegt sich um $w = r phi$.
- Die Bewegung steht *senkrecht auf dem Polstrahl* (der Verbindung Pol–Punkt).
- Die Endpunkte aller Verschiebungen liegen auf einer Geraden durch den Pol.
- Der Pol selbst bewegt sich nicht ($r = 0$).

#figure(
  cetz.canvas(length: 1.1cm, {
    dr.line((1, 0), (5, 0), stroke: scheibe-stroke)
    guide((0, 0), (6, 0))
    guide((0, 0), (5.5, 2.2))
    pfeil((1, 0), (1, 0.4), col: red)
    pfeil((3, 0), (3, 1.2), col: red)
    pfeil((5, 0), (5, 2), col: red)
    dr.content((0.55, 0.65), text(red)[$w_A = r_A phi$])
    dr.content((2.5, 1.45), text(red)[$w_C$])
    dr.content((4.2, 2.3), text(red)[$w_B = r_B phi$])
    dr.arc((1.6, 0), start: 0deg, stop: 21.8deg, radius: 1.6, mark: (end: ">"))
    dr.content((2.1, 0.35), $phi$)
    pole((0, 0), $P$, dx: -0.3, dy: -0.3)
    dr.content((1, -0.35), $A$)
    dr.content((3, -0.35), $C$)
    dr.content((5, -0.35), $B$)
    dr.content((6.9, 2.4), [Verschiebungsfigur])
  }),
  caption: [Scheibe $A B$ dreht um $P$. Die Verschiebungen (rot) stehen senkrecht auf dem Polstrahl
    und sind proportional zum Abstand. Ihre Spitzen liegen auf einer Geraden durch $P$.],
)

=== Pol im Unendlichen

Liegt der Pol im Unendlichen, dann dreht sich die Scheibe nicht. Sie *verschiebt sich
parallel* (Translation). Alle Punkte bewegen sich gleich weit und in dieselbe Richtung. Die
Bewegungsrichtung steht senkrecht auf der Richtung, in der der Pol liegt.

#figure(
  cetz.canvas(length: 1cm, {
    dr.line((0, 0), (4, 0), stroke: scheibe-stroke)
    pfeil((0, 0), (0, 1), col: red)
    pfeil((2, 0), (2, 1), col: red)
    pfeil((4, 0), (4, 1), col: red)
    guide((0, 0), (6.2, 0))
    pfeil((5.6, 0), (6.8, 0), col: gray)
    dr.content((7.7, 0), [$P$ im Unendlichen])
    dr.content((3.0, 1.2), text(red)[alle $w$ gleich])
  }),
  caption: [Pol im Unendlichen (nach rechts): reine Translation nach oben.],
)

// ---------------------------------------------------------------------------
== Wozu braucht man den Polplan?

Der Polplan löst im Kern eine Aufgabe: Er beschreibt die *Bewegung eines Tragwerks mit
Scheiben*. Daraus folgen drei Anwendungen.

+ *Verschieblichkeit prüfen.* Lässt sich der Polplan widerspruchsfrei zeichnen, dann kann
  sich das Tragwerk bewegen. Es entsteht eine *kinematische Kette*. Gibt es einen
  Widerspruch, dann ist das Tragwerk nicht verschieblich.
+ *Verschiebungsfigur zeichnen.* Aus dem Polplan folgen die Richtung und das Verhältnis aller
  Verschiebungen. Man braucht sie für das Prinzip der virtuellen Verschiebungen (PVV).
+ *Kraftgrößen bestimmen.* Man löst eine Bindung (Lager, Gelenk, Schnitt). Das System wird
  einfach verschieblich. Mit dem Polplan und dem PVV berechnet man die frei gewordene
  Kraftgröße ohne ein Gleichungssystem. Auch Einflusslinien entstehen so (Satz von
  Müller-Breslau).

#gc.tip(title: [Merksatz])[
  *Widerspruchsfreier Polplan $arrow.r.double$ verschieblich (kinematische Kette).* \
  *Widerspruch im Polplan $arrow.r.double$ nicht verschieblich.*
]

// ---------------------------------------------------------------------------
== Regeln zur Konstruktion

Es gibt wenige Regeln. Man wendet sie in beliebiger Reihenfolge an, bis alle Pole liegen.

=== Regel 1: Lager und Gelenke legen Pole fest

#figure(
  {
    let cell(body, cap) = block(width: 100%, {
      set par(justify: false)
      align(center)[#body #v(-0.2em) #cap]
    })
    grid(
      columns: (1fr, 1fr, 1fr),
      row-gutter: 1.2em,
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((0, 0), (2, 0), stroke: scheibe-stroke)
          festlager((0, 0))
          pole((0, 0), $P_(i F)$, dx: 0.1, dy: 0.5)
        }),
        [*Festlager*: \ Hauptpol _im_ Lager],
      ),
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((0, 0), (2, 0), stroke: scheibe-stroke)
          rollenlager((0, 0))
          guide((0, -1.0), (0, 1.5))
          pole((0, 0.9), $P_(i F)$, dx: 0.5, dy: 0)
        }),
        [*Rollenlager*: \ Hauptpol auf der Geraden \ *normal zur Bewegungsrichtung*],
      ),
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((0, 0), (2, 0), stroke: scheibe-stroke)
          dr.line((-1, -1.2), (0, 0), stroke: thin)
          hinge((0, 0))
          hinge((-1, -1.2))
          ground(-1.4, -0.6, -1.2)
          guide((-1.4, -1.68), (1.2, 1.44))
          pole((0.8, 0.96), $P_(i F)$, dx: 0.5, dy: 0)
        }),
        [*Pendelstab* zur Erde: \ Hauptpol auf der *Stabachse*],
      ),
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((-1.5, 0), (0, 0), stroke: scheibe-stroke)
          dr.line((0, 0), (1.5, 0.6), stroke: (
            paint: green.darken(30%),
            thickness: 2.5pt,
          ))
          hinge((0, 0))
          pole((0, 0), $N_(i j)$, dx: 0.1, dy: 0.5)
        }),
        [*Gelenk* zwischen Scheiben: \ Nebenpol _im_ Gelenk],
      ),
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((0, 0), (2, 0), stroke: scheibe-stroke)
          wall(0, -0.8, 0.8)
          dr.content((1, 0.5), text(8pt)[fest])
        }),
        [*Einspannung*: \ Scheibe ist _fest_, \ sie hat keinen Pol],
      ),
      cell(
        cetz.canvas(length: 0.9cm, {
          dr.line((0.15, 0), (2, 0), stroke: scheibe-stroke)
          dr.line((0, -0.8), (0, 0.8), stroke: thin)
          dr.line((0.15, -0.35), (0.15, 0.35), stroke: 1.5pt)
          wall(-0.1, -0.8, 0.8)
          pfeil((0.6, 0.5), (0.6, 1.1), col: red)
          guide((0.15, 0), (2.4, 0))
          dr.content((2.1, -0.4), text(8pt)[$P_(i F)$ im $infinity$])
        }),
        [*Schiebehülse* (Parallelführung): \ Pol im $infinity$, *normal zur Führung*],
      ),
    )
  },
  caption: [Pole an den wichtigsten Verbindungen. Rot: mögliche Bewegung. Gestrichelt: Gerade, auf der der Pol liegt.],
)

Merke:
- Das *Lager* sperrt eine Bewegung. Der Pol liegt dort, wo die gesperrte Verschiebung null ist:
  auf der *Wirkungslinie der Lagerkraft*.
- Ein *Pendelstab* oder *Rollenlager* sperrt genau eine Richtung. Es liefert deshalb nur eine
  *Gerade*, auf der der Pol liegt. Der Punkt selbst ist noch offen.
- Ein *Festlager* und ein *Gelenk* sperren zwei Richtungen. Sie liefern einen *Punkt*.
- Ein *Pendelstab zwischen zwei Scheiben* gibt eine Gerade für den Nebenpol: seine Stabachse.
- Zwei *parallele* Pendelstäbe schneiden sich im Unendlichen. Die Scheibe verschiebt sich
  dann senkrecht zu den Stäben.

=== Regel 2: Polsatz (Drei-Pole-Satz)

#gc.tip(title: [Polsatz])[
  Für drei Scheiben (zwei bewegliche und die Erde) liegen die drei Pole
  $P_(i F)$, $P_(j F)$ und $N_(i j)$ *auf einer Geraden*.
]

Der Satz hilft, wenn zwei der drei Pole bekannt sind. Dann liegt der dritte auf ihrer
Verbindungsgeraden. Ist von diesem dritten Pol eine zweite Gerade bekannt (zum Beispiel von
einem Rollenlager), dann folgt er als *Schnittpunkt*.

#figure(
  cetz.canvas(length: 1cm, {
    dr.rect(
      (-0.6, -0.9),
      (3.3, 1.0),
      stroke: scheibe-stroke,
      fill: blue.lighten(90%),
    )
    dr.rect(
      (3.3, -0.3),
      (6.6, 1.4),
      stroke: (paint: green.darken(30%), thickness: 2.5pt),
      fill: green.lighten(90%),
    )
    guide((-1.2, -0.2), (7.2, 1.2))
    pole((0, 0), $P_(1 F)$, dx: 0, dy: -0.4)
    pole((3.3, 0.55), $N_(12)$, dx: 0, dy: -0.4)
    pole((6, 1), $P_(2 F)$, dx: 0, dy: -0.4)
    dr.content((1.5, 0.7), text(blue)[Scheibe I])
    dr.content((4.9, 0.0), text(green.darken(30%))[Scheibe II])
  }),
  caption: [Polsatz: Die Hauptpole beider Scheiben und ihr Nebenpol liegen auf einer Geraden.],
)

=== Regel 3: Pole im Unendlichen

- Liegt ein Pol im Unendlichen, dann zeichnet man die *Gerade durch die anderen Pole parallel
  zu seiner Richtung*.
- Zwei Scheiben, die durch eine Schiebehülse oder zwei parallele Pendelstäbe verbunden sind,
  haben ihren Nebenpol im Unendlichen. Sie bewegen sich relativ zueinander nur durch
  Translation.
- Haben beide Scheiben denselben Hauptpol im Unendlichen, dann verschieben sie sich parallel.
- Eine Scheibe auf *zwei einwertigen Lagern* mit parallelen Lagerebenen hat ihren Hauptpol im
  Unendlichen. Beide Normalen sind parallel. Sie schneiden sich erst im Unendlichen. Die Scheibe
  verschiebt sich dann parallel (siehe Beispiel 5).
- *Normalkraftgelenk:* Es überträgt nur die Normalkraft. Die Scheiben bewegen sich relativ
  *in Stabrichtung*. Der Nebenpol liegt im Unendlichen, der Polstrahl steht *senkrecht zum Stab*.
- *Querkraftgelenk:* Es überträgt nur die Querkraft. Die Scheiben bewegen sich relativ
  *quer zum Stab*. Der Nebenpol liegt im Unendlichen, der Polstrahl liegt *in Stabrichtung*.
- In beiden Fällen gilt: Polstrahl und Bewegungsrichtung bilden einen *rechten Winkel*.

#figure(
  {
    set par(justify: false)
    grid(
      columns: (1fr, 1fr),
      column-gutter: 1em,
      align(center)[
        #cetz.canvas(length: 0.8cm, {
          dr.line((-2.5, 0), (-0.1, 0), stroke: scheibe-stroke)
          dr.line((0.1, 0), (2.5, 0), stroke: (
            paint: green.darken(30%),
            thickness: 2.5pt,
          ))
          dr.line((-0.1, -0.3), (-0.1, 0.3), stroke: thin)
          dr.line((0.1, -0.3), (0.1, 0.3), stroke: thin)
          pfeil((0.4, 0.7), (1.6, 0.7), col: red)
          guide((0, -1.2), (0, 1.4))
          dr.content((0, -1.6), text(8pt)[$N_(12)$ im $infinity$ (senkrecht)])
        })
        #v(-0.3em)
        *Normalkraftgelenk*: \ Bewegung horizontal, Polstrahl vertikal
      ],
      align(center)[
        #cetz.canvas(length: 0.8cm, {
          dr.line((-2.5, 0.2), (0, 0.2), stroke: scheibe-stroke)
          dr.line((0, -0.2), (2.5, -0.2), stroke: (
            paint: green.darken(30%),
            thickness: 2.5pt,
          ))
          dr.line((0, -0.4), (0, 0.4), stroke: thin)
          pfeil((1.2, -0.5), (1.2, -1.3), col: red)
          guide((-2.8, 0), (2.8, 0))
          dr.content((0, -1.6), text(8pt)[$N_(12)$ im $infinity$ (waagerecht)])
        })
        #v(-0.3em)
        *Querkraftgelenk*: \ Bewegung vertikal, Polstrahl horizontal
      ],
    )
  },
  caption: [Schematische Darstellung. Rot: Relativbewegung. Gestrichelt: Polstrahl, auf dem der Nebenpol im Unendlichen liegt.],
)

=== Regel 4: Eine feste Scheibe hat keinen Pol

Ist eine Scheibe eingespannt (oder starr mit der Erde verbunden), dann bewegt sie sich nicht.
Sie gehört zur Erde. Eine zweite Scheibe, die an ihr mit einem Gelenk hängt, dreht dann um
dieses Gelenk. Ihr Hauptpol liegt im Gelenk.

=== Regel 5: Widerspruch

Gibt eine Regel für denselben Pol *zwei verschiedene Orte*, dann hat der Polplan einen
*Widerspruch*. Zwei Fälle kommen oft vor:
- Der Polsatz fordert eine Gerade, aber ein bekannter Pol liegt nicht darauf.
- Zwei Geraden für denselben Pol schneiden sich nicht dort, wo ein dritter Zwang den Pol
  hinlegt.

Bei einem Widerspruch kann sich die Scheibe nur *in Ruhe* befinden. Das Tragwerk ist dann
*nicht verschieblich*.

#gc.tip(title: [Die sechs Regeln auf einen Blick (wie im Video)])[
  + Jedes unverschiebliche Gelenklager (zweiwertig) einer Scheibe ist deren *Hauptpol*.
  + Der Hauptpol einer verschieblich gelagerten Scheibe (einwertiges Lager) liegt auf der
    *Normalen zur Lagerebene*, also auf der Wirkungslinie der Lagerreaktion.
  + Jedes Momentengelenk zweier Scheiben ist deren gemeinsamer *Nebenpol*.
  + Zwei Hauptpole und der zugehörige Nebenpol liegen *auf einer Geraden*.
  + Ein Pol liegt *im Unendlichen*, wenn seine geometrischen Orte parallele Geraden bilden
    (Parallelverschiebung).
  + Der Nebenpol zweier Scheiben mit *Normalkraftgelenk* oder *Querkraftgelenk* liegt im
    Unendlichen auf dem Polstrahl *senkrecht zur Bewegungsrichtung*.

  Dazu gilt: Eine eingespannte Scheibe ist fest und hat keinen Pol. Gleiche Pole müssen an
  einem Ort liegen. Sonst gibt es einen *Widerspruch*.
]

// ---------------------------------------------------------------------------
== Schritt für Schritt zeichnen

+ *System aufnehmen.* Scheiben markieren und nummerieren. Lager und Gelenke notieren.
+ *Bekannte Punkte eintragen.* Alle Festlager und Gelenke zwischen Scheibe und Erde sind
  Hauptpole. Alle Gelenke zwischen zwei Scheiben sind Nebenpole.
+ *Bekannte Geraden eintragen.* Für jedes Rollenlager und jeden Pendelstab die Gerade
  (gestrichelt) zeichnen.
+ *Polsatz anwenden.* Gerade durch zwei bekannte Pole zeichnen. Den dritten Pol als
  Schnittpunkt mit einer bekannten Geraden bestimmen.
+ *Wiederholen*, bis jede Scheibe ihren Hauptpol hat (oder ein Widerspruch auftritt).
+ *Auswerten.*
  - Widerspruch: Das Tragwerk ist nicht verschieblich.
  - Kein Widerspruch: Das Tragwerk ist verschieblich. Die Verschiebungsfigur folgt aus den
    Polen (Verschiebung $perp$ Polstrahl, Betrag $r phi$).

Der Polplan macht keine Aussage über Zahlenwerte. Er sagt nur, *ob* und *wie* sich ein System
bewegt. Zahlen kommen mit der Kompatibilität der Gelenkpunkte: Ein Gelenkpunkt gehört zu zwei
Scheiben und bewegt sich für beide gleich weit, also $r_i phi_i = r_j phi_j$.

// ---------------------------------------------------------------------------
== Beispiele

=== Beispiel 1: Dreigelenkbogen (nicht verschieblich)

Zwei Scheiben I und II sind im Gelenk $G$ verbunden. Beide stehen auf einem Festlager ($A$
und $B$). $G$ liegt nicht auf der Geraden $A B$.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (4, 3), stroke: scheibe-stroke)
    dr.line((4, 3), (8, 0), stroke: (
      paint: green.darken(30%),
      thickness: 2.5pt,
    ))
    festlager((0, 0))
    festlager((8, 0))
    hinge((4, 3))
    guide((-0.5, 0), (8.5, 0))
    pole((0, 0), $P_(1 F)$, dx: 0, dy: 0.45)
    pole((8, 0), $P_(2 F)$, dx: 0, dy: 0.45)
    pole((4, 3), $N_(12)$, dx: 0.6, dy: 0.2)
    dr.content((1.5, 1.9), text(blue)[I])
    dr.content((6.5, 1.9), text(green.darken(30%))[II])
    dr.content((4, -0.4), text(red)[$N_(12)$ müsste hier liegen])
    pfeil((4, -0.1), (4, 0), col: red)
  }),
  caption: [Dreigelenkbogen. Polsatz verlangt $N_(12)$ auf der Geraden $A B$. Das Gelenk $G$
    liegt aber oben.],
)

+ Festlager $A$ gibt $P_(1 F) = A$. Festlager $B$ gibt $P_(2 F) = B$.
+ Das Gelenk $G$ gibt $N_(12) = G$.
+ Der Polsatz fordert: $P_(1 F)$, $N_(12)$, $P_(2 F)$ liegen auf einer Geraden.
+ $G$ liegt nicht auf der Geraden $A B$. *Widerspruch.*

*Ergebnis:* nicht verschieblich. Der Dreigelenkbogen ist ein stabiles, statisch bestimmtes
Tragwerk.

=== Beispiel 2: Zweiteiliger Träger mit Rollenlager (verschieblich)

Scheibe I hängt am Festlager $A$. Scheibe II ist durch ein Gelenk $G$ an I angeschlossen und
liegt auf einem horizontalen Rollenlager $C$. Hier ist $G$ nicht auf der Geraden $A C$.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (4, 2), stroke: scheibe-stroke)
    dr.line((4, 2), (8, 0), stroke: (
      paint: green.darken(30%),
      thickness: 2.5pt,
    ))
    festlager((0, 0))
    rollenlager((8, 0))
    hinge((4, 2))
    guide((0, 0), (8.6, 4.3))
    guide((8, -0.8), (8, 4.5))
    pole((0, 0), $P_(1 F)$, dx: -0.2, dy: 0.5)
    pole((4, 2), $N_(12)$, dx: -0.1, dy: 0.5)
    pole((8, 4), $P_(2 F)$, dx: 0.7, dy: 0)
    dr.content((1.5, 1.3), text(blue)[I])
    dr.content((6.5, 0.8), text(green.darken(30%))[II])
  }),
  caption: [Der Hauptpol $P_(2 F)$ entsteht als Schnitt der Geraden $A G$ mit der Senkrechten
    durch das Rollenlager $C$.],
)

+ $P_(1 F) = A$ (Festlager) und $N_(12) = G$ (Gelenk).
+ Rollenlager $C$ (horizontal verschieblich): $P_(2 F)$ liegt auf der *Senkrechten durch $C$*.
+ Polsatz: $P_(2 F)$ liegt auch auf der Geraden $A G$.
+ Der Schnitt beider Geraden ist $P_(2 F)$. Er liegt eindeutig fest und es gibt *keinen
  Widerspruch*.

*Ergebnis:* verschieblich, es ist eine kinematische Kette mit einem Freiheitsgrad.

*Verschiebungsfigur.* Scheibe I dreht um $A$, Scheibe II um $P_(2 F)$. Der Punkt $G$ gehört zu
beiden Scheiben. Er bewegt sich senkrecht zu $A G$. Der Punkt $C$ bewegt sich senkrecht zu
$P_(2 F) C$, also horizontal. Beide Scheiben drehen in *entgegengesetztem Sinn*.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (4, 2), stroke: (
      paint: gray,
      thickness: 1.5pt,
      dash: "dashed",
    ))
    dr.line((4, 2), (8, 0), stroke: (
      paint: gray,
      thickness: 1.5pt,
      dash: "dashed",
    ))
    dr.line((0, 0), (3.8, 2.4), stroke: scheibe-stroke)
    dr.line((3.8, 2.4), (7.6, 0), stroke: (
      paint: green.darken(30%),
      thickness: 2.5pt,
    ))
    festlager((0, 0))
    dr.line((7.1, -0.4), (8.1, -0.4), stroke: thin)
    dr.circle((7.6, -0.5), radius: 0.1, fill: white, stroke: thin)
    ground(7.0, 8.2, -0.6)
    pfeil((4, 2), (3.8, 2.4), col: red)
    pfeil((8, 0), (7.6, 0), col: red)
    pole((0, 0), $P_(1 F)$, dx: -0.2, dy: 0.5)
    pole((8, 4), $P_(2 F)$, dx: 0.7, dy: 0)
    dr.content((3.4, 2.8), text(red)[$w_G$])
    dr.content((8.3, 0.3), text(red)[$w_C$])
    dr.content((1.0, 2.1), text(blue)[$phi_1$ gegen den \ Uhrzeigersinn])
    dr.content((6.6, 2.3), text(green.darken(30%))[$phi_2$ im \ Uhrzeigersinn])
  }),
  caption: [Verschiebungsfigur (stark übertrieben). Gestrichelt: Ausgangslage. Aus
    $r_G phi_1 = r_G phi_2$ folgt hier $phi_1 = phi_2$, weil $G$ von beiden Polen gleich weit
    entfernt ist.],
)

=== Beispiel 3: Einfacher Balken (nicht verschieblich)

Ein Balken liegt links auf einem Festlager $A$ und rechts auf einem horizontalen Rollenlager $B$.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (6, 0), stroke: scheibe-stroke)
    festlager((0, 0))
    rollenlager((6, 0))
    guide((6, -1.0), (6, 1.5))
    pole((0, 0), $P_(1 F)$, dx: 0, dy: 0.5)
    dr.content((6.9, 1.0), text(red)[$P_(1 F)$ hier?])
    dr.content((3, 0.4), text(blue)[I])
  }),
  caption: [Das Festlager legt $P_(1 F)$ auf $A$. Das Rollenlager legt $P_(1 F)$ auf die
    Senkrechte durch $B$. $A$ liegt nicht darauf.],
)

+ Das Festlager gibt $P_(1 F) = A$.
+ Das Rollenlager gibt eine Gerade für $P_(1 F)$: die Senkrechte durch $B$.
+ $A$ liegt nicht auf dieser Senkrechten. *Widerspruch.*

*Ergebnis:* nicht verschieblich. Die Scheibe hat keine Bewegung, die beide Lager zulassen.
Lässt man das Rollenlager weg, dann fällt der Widerspruch weg. Der Balken dreht dann um $A$.
Er ist verschieblich ($f = 3 - 2 = 1$).

=== Beispiel 4: Sonderfall – Gelenke auf einer Geraden

Beim Dreigelenkbogen aus Beispiel 1 liege nun $G$ *auf* der Geraden $A B$. Der Polsatz ist
erfüllt. Der Polplan hat also keinen Widerspruch.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (4, 0), stroke: scheibe-stroke)
    dr.line((4, 0), (8, 0), stroke: (
      paint: green.darken(30%),
      thickness: 2.5pt,
    ))
    festlager((0, 0))
    festlager((8, 0))
    hinge((4, 0))
    guide((-0.5, 0), (8.5, 0))
    pole((0, 0), $P_(1 F)$, dx: 0, dy: 0.45)
    pole((4, 0), $N_(12)$, dx: 0, dy: 0.45)
    pole((8, 0), $P_(2 F)$, dx: 0, dy: 0.45)
    pfeil((4, 0), (4, -0.8), col: red)
    dr.content((4.5, -0.8), text(red)[$w_G$])
  }),
  caption: [Alle drei Gelenke auf einer Geraden: $G$ kann sich momentan senkrecht bewegen.],
)

Der Polplan geht auf. Das Tragwerk ist also *verschieblich*. Wirkt oben eine Kraft, dann haben
die Stabkräfte in der Lage der Stäbe keine vertikale Komponente. Das System weicht nach unten
aus. Genau genommen ist der Bogen nur *momentan (infinitesimal) verschieblich*: Der Punkt $G$
kann sich zunächst senkrecht bewegen, danach verlängern sich die Stäbe. Man nennt diese Lage
*kritisch*. Solch ein
System taugt als Tragwerk nicht: Schon eine kleine Last erzeugt unendlich große Kräfte.

#gc.warning(title: [Achtung])[
  Das Abzählkriterium $f = 3 n - r$ erkennt diesen Fall nicht. Es sagt für den Bogen oben
  $f = 3 dot 2 - 6 = 0$. Der Polplan zeigt die Verschieblichkeit trotzdem.
]

=== Beispiel 5: Skateboard – zwei einwertige Lager (verschieblich)

Eine Scheibe liegt auf zwei einwertigen Lagern, deren Normalen beide senkrecht stehen.

#figure(
  cetz.canvas(length: 0.9cm, {
    dr.line((0, 0), (5, 0), stroke: scheibe-stroke)
    rollenlager((0, 0))
    rollenlager((5, 0))
    guide((0, -1.0), (0, 1.8))
    guide((5, -1.0), (5, 1.8))
    pfeil((0.8, 0.5), (4.2, 0.5), col: red)
    dr.content((2.5, 0.9), text(red)[Translation])
    dr.content((2.5, 1.7), [$P_(1 F)$ im $infinity$ (nach oben)])
  }),
  caption: [Zwei parallele Normalen: Der Hauptpol liegt im Unendlichen. Die Scheibe verschiebt sich
    parallel.],
)

Beide Normalen sind parallel. Sie schneiden sich erst im Unendlichen. Dort liegt $P_(1 F)$. Der
Polplan geht auf. *Ergebnis:* verschieblich.

=== Beispiel 6: Eine Scheibe mit zwei Festlagern (nicht verschieblich)

Eine einzige Scheibe steht auf zwei zweiwertigen Lagern. Nach Regel 1 wäre jedes Lager ein
Hauptpol dieser Scheibe. Es gibt aber nur *einen* Hauptpol je Scheibe. Das ist ein
*Widerspruch*. *Ergebnis:* nicht verschieblich.

=== Beispiel 7: Drei Scheiben mit zwei Festlagern

Drei Scheiben I, II und III sind durch zwei Gelenke verbunden. Die Scheiben I und III stehen auf
Festlagern. Die Pole $P_(1 F) = A$, $P_(3 F) = B$, $N_(12) = G_1$ und $N_(23) = G_2$ sind bekannt.
Der Polsatz gibt zwei Geraden:
- $P_(1 F)$, $N_(12)$, $P_(2 F)$ liegen auf der Geraden $A G_1$.
- $P_(2 F)$, $N_(23)$, $P_(3 F)$ liegen auf der Geraden $B G_2$.

Der Hauptpol $P_(2 F)$ muss auf beiden Geraden liegen. Es gibt zwei Fälle.

#figure(
  {
    set par(justify: false)
    grid(
      columns: (1fr, 1fr),
      column-gutter: 1em,
      align(center)[
        #cetz.canvas(length: 0.5cm, {
          dr.line((0, 0), (3, 2), stroke: scheibe-stroke)
          dr.line((3, 2), (7, 0), stroke: (
            paint: green.darken(30%),
            thickness: 2.5pt,
          ))
          dr.line((7, 0), (10, 2), stroke: (
            paint: orange.darken(10%),
            thickness: 2.5pt,
          ))
          festlager((0, 0))
          festlager((10, 2))
          hinge((3, 2))
          hinge((7, 0))
          guide((-1.5, -1), (4.5, 3))
          guide((5.5, -1.67), (11.5, 2.33))
          pfeil((11.2, 3.2), (12.4, 4.0), col: gray)
          dr.content((9.8, 4.2), text(8pt)[$P_(2 F)$ im $infinity$])
        })
        #v(-0.3em)
        *Fall a:* parallele Geraden \ $P_(2 F)$ im Unendlichen, Parallelverschiebung
      ],
      align(center)[
        #cetz.canvas(length: 0.5cm, {
          dr.line((0, 0), (3, 2), stroke: scheibe-stroke)
          dr.line((3, 2), (7, 2), stroke: (
            paint: green.darken(30%),
            thickness: 2.5pt,
          ))
          dr.line((7, 2), (10, 0), stroke: (
            paint: orange.darken(10%),
            thickness: 2.5pt,
          ))
          festlager((0, 0))
          festlager((10, 0))
          hinge((3, 2))
          hinge((7, 2))
          guide((0, 0), (5.7, 3.8))
          guide((10, 0), (4.3, 3.8))
          pole((5, 3.33), $P_(2 F)$, dx: 0, dy: 0.6)
        })
        #v(-0.3em)
        *Fall b:* die Geraden schneiden sich \ $P_(2 F)$ im Schnittpunkt
      ],
    )
  },
  caption: [Drei Scheiben. In beiden Fällen lässt sich $P_(2 F)$ widerspruchsfrei bestimmen.],
)

*Ergebnis:* In beiden Fällen geht der Polplan auf. Das System ist *kinematisch verschieblich*.
Im Fall a verschiebt sich die mittlere Scheibe parallel. Im Fall b dreht sie um den
Schnittpunkt.

=== Beispiel 8: Zwei Scheiben mit Festlager und Rollenlager

Das ist Beispiel 2. Das Video lässt hier Kräfte und Maße weg: Zum Konstruieren des Polplans
braucht man nur die Lager, Gelenke und Winkel der Stäbe. Man löscht alle Lasten und Maße aus
der Zeichnung. Der Hauptpol $P_(2 F)$ liegt am Schnittpunkt der Geraden $P_(1 F) N_(12)$ mit der
Normalen des Rollenlagers. Der Polplan geht auf. *Ergebnis:* kinematisch verschieblich.

// ---------------------------------------------------------------------------
== Zusammenhang mit dem Abzählkriterium

Für $n$ Scheiben und $r$ Bindungen gilt der Freiheitsgrad
$ f = 3 n - r $
Dabei zählt ein Festlager oder Gelenk zwischen Scheibe und Erde als $r = 2$, ein Gelenk
zwischen zwei Scheiben als $r = 2$, ein Pendelstab oder Rollenlager als $r = 1$ und eine
Einspannung als $r = 3$.

- $f > 0$: Das System ist *sicher verschieblich*. Der Polplan zeigt, wie.
- $f <= 0$: Das System kann starr sein, aber es muss nicht. Hier entscheidet der Polplan.
  Ein Widerspruch beweist, dass es nicht verschieblich ist.

Das Abzählkriterium ist also nur *notwendig*, der Polplan ist die *genaue Prüfung*.

// ---------------------------------------------------------------------------
== Typische Fehler

- *Senkrechte und Waagerechte vertauscht.* Ein horizontal verschiebliches Rollenlager gibt eine
  *senkrechte* Gerade. Die Pole liegen auf der Normalen zur Bewegung.
- *Verschiebung parallel statt senkrecht zum Polstrahl gezeichnet.*
- *Pol der Erde vergessen.* Jede bewegliche Scheibe braucht einen Hauptpol.
- *Polsatz auf falsche Scheiben angewendet.* Der Nebenpol $N_(i j)$ gehört zu $P_(i F)$ und
  $P_(j F)$, nicht zu einem dritten Paar.
- *Pol im Unendlichen übersehen.* Parallele Geraden schneiden sich nicht im Endlichen.
- *Drehsinn nicht beachtet.* Zwei Scheiben, die an einem Gelenk gekoppelt sind, drehen oft
  entgegengesetzt (siehe Beispiel 2).

#gc.tip(title: [Weiterführend])[
  Die Anwendung im PVV mit Arbeitsgleichungen steht in Kapitel _Kolloquium 1_ (Aufgabe 1)
  und in der Zusammenfassung zum PVV.
]
