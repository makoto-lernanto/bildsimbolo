// Horizonto — cifereca horizonto: suno el koncentraj arkoj super neona krado.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let horizonto = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#070d2b"),
    rgb("#111744"),
    rgb("#2a1b55"),
    angle: 180deg,
  ),
)[
  // Steloj en la cifereca ĉielo
  #let steloj = (
    (72pt, 98pt, 2.6pt, 35%),
    (150pt, 150pt, 1.8pt, 50%),
    (390pt, 112pt, 2.2pt, 40%),
    (434pt, 190pt, 1.6pt, 55%),
    (104pt, 206pt, 1.8pt, 45%),
    (322pt, 82pt, 1.6pt, 50%),
  )
  #for (koordinato_x, koordinato_y, radiuso, travidebleco) in steloj {
    place(
      top + left,
      dx: koordinato_x - radiuso,
      dy: koordinato_y - radiuso,
      circle(
        radius: radiuso,
        fill: rgb("#bfe9ff").transparentize(travidebleco),
      ),
    )
  }

  // Varma heloro malantaŭ la suno
  #place(
    top + left,
    dx: 256pt - 190pt,
    dy: 306pt - 190pt,
    circle(
      radius: 190pt,
      fill: gradient.radial(
        rgb("#ff995e").transparentize(58%),
        rgb("#ff995e").transparentize(100%),
        center: (50%, 50%),
        radius: 55%,
      ),
    ),
  )

  // Koncentraj arkoj de la suno, centritaj sur la horizonto
  #place(
    top + left,
    dx: 256pt - 162pt,
    dy: 306pt - 162pt,
    circle(
      radius: 162pt,
      stroke: (paint: rgb("#ffc15a").transparentize(65%), thickness: 2.5pt),
    ),
  )
  #place(
    top + left,
    dx: 256pt - 128pt,
    dy: 306pt - 128pt,
    circle(
      radius: 128pt,
      stroke: (paint: rgb("#ffb347").transparentize(45%), thickness: 5pt),
    ),
  )

  // La suna duondisko
  #place(
    top + left,
    dx: 256pt - 94pt,
    dy: 306pt - 94pt,
    circle(
      radius: 94pt,
      fill: gradient.radial(
        rgb("#fff6cc"),
        rgb("#ffc15a"),
        rgb("#ff7a5c"),
        center: (50%, 30%),
        radius: 80%,
      ),
    ),
  )

  // Skana linioj tra la suna disko
  #for (koordinato_y, larĝo, alto, travidebleco) in (
    (232pt, 112pt, 3.5pt, 76%),
    (252pt, 150pt, 3.5pt, 76%),
    (272pt, 170pt, 3.5pt, 76%),
    (292pt, 180pt, 5pt, 62%),
  ) {
    place(
      top + left,
      dx: 256pt - larĝo / 2,
      dy: koordinato_y,
      rect(
        width: larĝo,
        height: alto,
        radius: alto / 2,
        fill: rgb("#0b1235").transparentize(travidebleco),
      ),
    )
  }

  // La grundo sub la horizonto
  #place(
    top + left,
    dx: 0pt,
    dy: 306pt,
    rect(
      width: 512pt,
      height: 206pt,
      fill: gradient.linear(
        rgb("#0a1740"),
        rgb("#060d28"),
        rgb("#030817"),
        angle: 180deg,
      ),
    ),
  )

  // Perspektivaj vertikalaj linioj de la krado
  #for multipliko in range(-4, 5) {
    let koordinato_malsupre = 256pt + multipliko * 96pt
    let koordinato_supre = 256pt + (koordinato_malsupre - 256pt) * (18 / 206)
    place(
      top + left,
      dx: 0pt,
      dy: 0pt,
      curve(
        fill: none,
        stroke: (
          paint: rgb("#5eead4").transparentize(48%),
          thickness: 2.5pt,
          cap: "round",
        ),
        curve.move((koordinato_supre, 324pt)),
        curve.line((koordinato_malsupre, 512pt)),
      ),
    )
  }

  // Perspektivaj horizontalaj linioj de la krado
  #for (koordinato_y, travidebleco) in (
    (324pt, 35%),
    (346pt, 40%),
    (376pt, 45%),
    (416pt, 50%),
    (468pt, 55%),
  ) {
    place(
      top + left,
      dx: 0pt,
      dy: koordinato_y,
      rect(
        width: 512pt,
        height: 2.5pt,
        fill: rgb("#5eead4").transparentize(travidebleco),
      ),
    )
  }

  // Brila horizonta linio
  #place(
    top + left,
    dx: 0pt,
    dy: 303pt,
    rect(
      width: 512pt,
      height: 6pt,
      fill: gradient.linear(
        rgb("#7df9ff").transparentize(100%),
        rgb("#7df9ff"),
        rgb("#e6ffff"),
        rgb("#7df9ff"),
        rgb("#7df9ff").transparentize(100%),
        angle: 90deg,
      ),
    ),
  )

  // Ciferecaj tuŝmarkoj sur la horizonto
  #for koordinato_x in (68pt, 444pt) {
    place(
      top + left,
      dx: koordinato_x - 1.5pt,
      dy: 290pt,
      rect(width: 3pt, height: 13pt, radius: 1.5pt, fill: rgb("#9ff6ff").transparentize(25%)),
    )
  }
]

#place(top + left, horizonto)
