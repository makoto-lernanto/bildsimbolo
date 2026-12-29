// Vendredo — la kvina tago de la semajno en cifereca HUD-kalendaro.
// La kvina luma kolumno portas la stelon de Venuso.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let stelo(centro_x, centro_y, ekstera_radiuso, interna_radiuso, koloro) = {
  let punktoj = ()
  for indekso in range(10) {
    let angulo = (-90 + indekso * 36) * 1deg
    let radiuso = if calc.rem(indekso, 2) == 0 { ekstera_radiuso } else { interna_radiuso }
    punktoj.push((
      centro_x + radiuso * calc.cos(angulo),
      centro_y + radiuso * calc.sin(angulo),
    ))
  }
  polygon(fill: koloro, ..punktoj)
}

#let vendredo = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#120724"),
    rgb("#241040"),
    rgb("#3a114f"),
    angle: 155deg,
  ),
)[
  // Subtila krada fono de la HUD
  #let krada_punkto = rgb("#c79bff").transparentize(82%)
  #for vico in range(8) {
    for kolumno in range(8) {
      place(
        top + left,
        dx: 52pt + kolumno * 58pt - 1.5pt,
        dy: 50pt + vico * 58pt - 1.5pt,
        circle(radius: 1.5pt, fill: krada_punkto),
      )
    }
  }

  // Rozkolora brilo malantaŭ la panelo
  #place(
    top + left,
    dx: 256pt - 220pt,
    dy: 256pt - 220pt,
    circle(
      radius: 220pt,
      fill: gradient.radial(
        rgb("#ff5e8a").transparentize(72%),
        rgb("#ff5e8a").transparentize(100%),
        center: (50%, 50%),
        radius: 60%,
      ),
    ),
  )

  // Kvar etaj ciferecaj fajreroj ekster la panelo
  #let fajrero(koordinato_x, koordinato_y, grandeco, travidebleco) = place(
    top + left,
    dx: koordinato_x - grandeco,
    dy: koordinato_y - grandeco,
    stelo(
      grandeco,
      grandeco,
      grandeco,
      grandeco * 0.42,
      rgb("#ffd166").transparentize(travidebleco),
    ),
  )
  #fajrero(84pt, 94pt, 9pt, 30%)
  #fajrero(430pt, 88pt, 7pt, 40%)
  #fajrero(434pt, 424pt, 10pt, 35%)
  #fajrero(76pt, 420pt, 6pt, 45%)

  // Tranĉitangula HUD-panelo
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: gradient.linear(
        rgb("#210e40"),
        rgb("#170a2f"),
        angle: 160deg,
      ),
      stroke: (
        paint: gradient.linear(
          rgb("#ff7aa8"),
          rgb("#b388ff"),
          angle: 130deg,
        ),
        thickness: 3pt,
        join: "round",
      ),
      (72pt, 136pt),
      (440pt, 136pt),
      (472pt, 168pt),
      (472pt, 344pt),
      (440pt, 376pt),
      (72pt, 376pt),
      (40pt, 344pt),
      (40pt, 168pt),
    ),
  )
  // Interna skizo de la panelo
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: none,
      stroke: (paint: rgb("#b388ff").transparentize(78%), thickness: 1.8pt),
      (78pt, 146pt),
      (434pt, 146pt),
      (462pt, 174pt),
      (462pt, 338pt),
      (434pt, 366pt),
      (78pt, 366pt),
      (50pt, 338pt),
      (50pt, 174pt),
    ),
  )

  // Supraj ornamaj strekoj de la panelo
  #place(
    top + left,
    dx: 94pt,
    dy: 160pt,
    rect(width: 38pt, height: 4pt, radius: 2pt, fill: rgb("#ff7aa8").transparentize(15%)),
  )
  #place(
    top + left,
    dx: 380pt,
    dy: 160pt,
    rect(width: 38pt, height: 4pt, radius: 2pt, fill: rgb("#b388ff").transparentize(25%)),
  )

  // Sep tagoj de la semajno
  #let unua_centro_x = 88pt
  #let paŝo = 56pt
  #let vertikala_centro = 256pt
  #for indekso in range(7) {
    let centro_x = unua_centro_x + indekso * paŝo
    if indekso == 4 {
      // Vendredo: brila kolumno
      place(
        top + left,
        dx: centro_x - 70pt,
        dy: vertikala_centro - 70pt,
        circle(
          radius: 70pt,
          fill: gradient.radial(
            rgb("#ffb347").transparentize(55%),
            rgb("#ffb347").transparentize(100%),
            center: (50%, 50%),
            radius: 55%,
          ),
        ),
      )
      place(
        top + left,
        dx: centro_x - 24pt,
        dy: vertikala_centro - 87pt,
        rect(
          width: 48pt,
          height: 174pt,
          radius: 20pt,
          fill: gradient.linear(
            rgb("#ff5e8a"),
            rgb("#ff8f5c"),
            rgb("#ffd166"),
            angle: 170deg,
          ),
          stroke: (paint: rgb("#fff4d6").transparentize(45%), thickness: 2.5pt),
        ),
      )
      // Stelo de Venuso
      place(
        top + left,
        dx: centro_x - 26pt,
        dy: vertikala_centro - 26pt + 4pt,
        stelo(26pt, 26pt, 26pt, 11pt, rgb("#3a114f").transparentize(70%)),
      )
      place(
        top + left,
        dx: centro_x - 26pt,
        dy: vertikala_centro - 26pt,
        stelo(26pt, 26pt, 26pt, 11pt, rgb("#fff8e2")),
      )
      // Supraj kaj malsupraj punktetoj de la aktiva kolumno
      place(
        top + left,
        dx: centro_x - 4pt,
        dy: vertikala_centro - 73pt,
        circle(radius: 4pt, fill: rgb("#fff8e2").transparentize(20%)),
      )
      place(
        top + left,
        dx: centro_x - 4pt,
        dy: vertikala_centro + 69pt,
        circle(radius: 4pt, fill: rgb("#fff8e2").transparentize(20%)),
      )
      // Indikilo sub la kolumno
      place(
        top + left,
        dx: centro_x - 17pt,
        dy: 350pt,
        rect(width: 34pt, height: 5pt, radius: 2.5pt, fill: rgb("#ffd166")),
      )
    } else {
      // Neaktiva tago
      place(
        top + left,
        dx: centro_x - 19pt,
        dy: vertikala_centro - 69pt,
        rect(
          width: 38pt,
          height: 138pt,
          radius: 14pt,
          fill: gradient.linear(
            rgb("#2d1856"),
            rgb("#1d0f3a"),
            angle: 180deg,
          ),
          stroke: (paint: rgb("#8f6bd6").transparentize(55%), thickness: 2pt),
        ),
      )
      place(
        top + left,
        dx: centro_x - 5pt,
        dy: vertikala_centro - 53pt,
        circle(radius: 5pt, fill: rgb("#b388ff").transparentize(35%)),
      )
      place(
        top + left,
        dx: centro_x - 11pt,
        dy: 350pt,
        rect(width: 22pt, height: 5pt, radius: 2.5pt, fill: rgb("#8f6bd6").transparentize(45%)),
      )
    }
  }
]

#place(top + left, vendredo)
