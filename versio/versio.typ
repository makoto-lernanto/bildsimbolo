// Versio — ĉefa branĉo kun forkiĝanta branĉo, kiel versigrafeo.
// La grafeo estas la «V» de Versio kaj samtempe la stato de la deponejo.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let versio = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#0a1620"),
    rgb("#102c34"),
    rgb("#0a1a22"),
    angle: 150deg,
  ),
)[
  // Mola brilo malantaŭ la grafeo
  #place(
    top + left,
    dx: 256pt - 210pt,
    dy: 256pt - 210pt,
    circle(
      radius: 210pt,
      fill: gradient.radial(
        rgb("#4fe3b0").transparentize(72%),
        rgb("#4fe3b0").transparentize(100%),
        center: (50%, 50%),
        radius: 55%,
      ),
    ),
  )

  // Subtila krado de la historio
  #let krado = rgb("#8ff7d0").transparentize(90%)
  #for koordinato_y in (128pt, 256pt, 384pt) {
    place(
      top + left,
      dx: 84pt,
      dy: koordinato_y,
      rect(width: 344pt, height: 3pt, radius: 1.5pt, fill: krado),
    )
  }
  #for koordinato_x in (128pt, 256pt, 384pt) {
    place(
      top + left,
      dx: koordinato_x,
      dy: 84pt,
      rect(width: 3pt, height: 344pt, radius: 1.5pt, fill: krado),
    )
  }

  // Ĉefa branĉo
  #place(
    top + left,
    dx: 166pt - 11pt,
    dy: 110pt,
    rect(
      width: 22pt,
      height: 292pt,
      radius: 11pt,
      fill: gradient.linear(
        rgb("#9af8d2"),
        rgb("#43dba0"),
        angle: 180deg,
      ),
    ),
  )

  // Flanka branĉo: forkiĝas de la meza nodo al la dekstra supra nodo
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: (paint: rgb("#ffb86b"), thickness: 22pt, cap: "round"),
      curve.move((166pt, 268pt)),
      curve.cubic((256pt, 268pt), (350pt, 244pt), (350pt, 172pt)),
    ),
  )

  // Nodoj de la ĉefa branĉo
  #let nodo(koordinato_x, koordinato_y, koloro) = {
    place(
      top + left,
      dx: koordinato_x - 28pt,
      dy: koordinato_y - 28pt,
      circle(
        radius: 28pt,
        fill: rgb("#0d2229"),
        stroke: (paint: koloro, thickness: 12pt),
      ),
    )
    place(
      top + left,
      dx: koordinato_x - 8pt,
      dy: koordinato_y - 8pt,
      circle(radius: 8pt, fill: koloro),
    )
  }
  #nodo(166pt, 132pt, rgb("#7df2c4"))
  #nodo(166pt, 268pt, rgb("#7df2c4"))
  #nodo(166pt, 378pt, rgb("#7df2c4"))

  // Nodo de la flanka branĉo
  #nodo(350pt, 172pt, rgb("#ffb86b"))

  // Ligo de la fina nodo al la etikedo
  #place(
    top + left,
    dx: 190pt,
    dy: 374pt,
    rect(
      width: 56pt,
      height: 8pt,
      radius: 4pt,
      fill: rgb("#7df2c4").transparentize(30%),
    ),
  )

  // Malgranda etikedo «versio» ĉe la fina nodo
  #place(
    top + left,
    dx: 222pt,
    dy: 360pt,
    polygon(
      fill: rgb("#7df2c4"),
      (0pt, 0pt),
      (72pt, 0pt),
      (98pt, 18pt),
      (72pt, 36pt),
      (0pt, 36pt),
    ),
  )
  #place(
    top + left,
    dx: 240pt,
    dy: 370pt,
    circle(radius: 8pt, fill: rgb("#0d2229")),
  )
]

#place(top + left, versio)
