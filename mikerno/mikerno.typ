// MiKerno — «mi» + «kerno»: cifereca kernsemo en heksagona procesoro.
// La cirkvitoj eliras el la kerno; en la centro staras la geometria vorto «mia» («my»), kies punkto estas la brilanta verda stelo de Esperanto.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let heksagono(centro_x, centro_y, radiuso) = {
  let punktoj = ()
  for indekso in range(6) {
    let angulo = indekso * 60deg
    punktoj.push((
      centro_x + radiuso * calc.cos(angulo),
      centro_y + radiuso * calc.sin(angulo),
    ))
  }
  punktoj
}

#let mikerno = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#041a18"),
    rgb("#0c342e"),
    rgb("#041615"),
    angle: 155deg,
  ),
)[
  // Verda brilo malantaŭ la kerno
  #place(
    top + left,
    dx: 256pt - 205pt,
    dy: 256pt - 205pt,
    circle(
      radius: 205pt,
      fill: gradient.radial(
        rgb("#5eead4").transparentize(68%),
        rgb("#5eead4").transparentize(100%),
        center: (50%, 50%),
        radius: 55%,
      ),
    ),
  )

  // Subtila granda heksagona krado
  #let granda_krado = heksagono(256pt, 256pt, 220pt)
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: none,
      stroke: (paint: rgb("#6fe3c1").transparentize(86%), thickness: 3pt),
      ..granda_krado,
    ),
  )

  // Cirkvitaj kondukiloj ĉirkaŭ la procesoro
  #let kerno_radiuso = 154pt
  #let apotemo = kerno_radiuso * calc.sqrt(3) / 2
  #for indekso in range(6) {
    let angulo = (30 + indekso * 60) * 1deg
    let direkto = (calc.cos(angulo), calc.sin(angulo))
    let tangento = (-calc.sin(angulo), calc.cos(angulo))
    let starto = (
      256pt + direkto.at(0) * (apotemo - 4pt),
      256pt + direkto.at(1) * (apotemo - 4pt),
    )
    let kurbo_1 = (
      256pt + direkto.at(0) * (apotemo + 32pt),
      256pt + direkto.at(1) * (apotemo + 32pt),
    )
    let kurbo_2 = (
      kurbo_1.at(0) + tangento.at(0) * 34pt,
      kurbo_1.at(1) + tangento.at(1) * 34pt,
    )
    // Kondukilo
    place(
      top + left,
      dx: 0pt,
      dy: 0pt,
      curve(
        fill: none,
        stroke: (
          paint: rgb("#5eead4").transparentize(20%),
          thickness: 6pt,
          cap: "round",
          join: "round",
        ),
        curve.move(starto),
        curve.line(kurbo_1),
        curve.line(kurbo_2),
      ),
    )
    // Kontakta punkto
    place(
      top + left,
      dx: kurbo_2.at(0) - 15pt,
      dy: kurbo_2.at(1) - 15pt,
      circle(
        radius: 15pt,
        fill: rgb("#0a2a26"),
        stroke: (paint: rgb("#ffd166").transparentize(35%), thickness: 3pt),
      ),
    )
    place(
      top + left,
      dx: kurbo_2.at(0) - 8pt,
      dy: kurbo_2.at(1) - 8pt,
      circle(radius: 8pt, fill: rgb("#ffd166")),
    )
  }

  // La heksagona procesoro
  #let kerno_punktoj = heksagono(256pt, 256pt, kerno_radiuso)
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: none,
      stroke: (paint: rgb("#5eead4").transparentize(78%), thickness: 26pt, join: "round"),
      ..kerno_punktoj,
    ),
  )
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: gradient.linear(
        rgb("#0e3b34"),
        rgb("#07211f"),
        rgb("#041514"),
        angle: 150deg,
      ),
      stroke: (
        paint: gradient.linear(
          rgb("#ffd166"),
          rgb("#6fe3c1"),
          rgb("#3cc8b0"),
          angle: 135deg,
        ),
        thickness: 11pt,
        join: "round",
      ),
      ..kerno_punktoj,
    ),
  )
  // Interna heksagona skizo
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: none,
      stroke: (paint: rgb("#8af0cf").transparentize(72%), thickness: 3pt),
      ..heksagono(256pt, 256pt, 133pt),
    ),
  )

  // Geometria vorto «mia» (esperante «mia» = «my») en la kerno
  #let inko = rgb("#e8fff5")
  #let streko = (paint: inko, thickness: 15pt, cap: "round", join: "round")
  // m
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: streko,
      curve.move((181.4pt, 302.8pt)),
      curve.line((181.4pt, 252.7pt)),
      curve.cubic((181.4pt, 238.0pt), (207.6pt, 238.0pt), (207.6pt, 252.7pt)),
      curve.line((207.6pt, 302.8pt)),
    ),
  )
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: streko,
      curve.move((207.6pt, 252.7pt)),
      curve.cubic((207.6pt, 238.0pt), (233.9pt, 238.0pt), (233.9pt, 252.7pt)),
      curve.line((233.9pt, 302.8pt)),
    ),
  )
  // i
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: streko,
      curve.move((262.6pt, 242.1pt)),
      curve.line((262.6pt, 302.8pt)),
    ),
  )
  // La verda stelo de Esperanto kiel punkto super la «i»
  #let stelo(centro_x, centro_y, ekstera, interna) = {
    let punktoj = ()
    for indekso in range(10) {
      let angulo = (-90 + indekso * 36) * 1deg
      let radiuso = if calc.rem(indekso, 2) == 0 { ekstera } else { interna }
      punktoj.push((
        centro_x + radiuso * calc.cos(angulo),
        centro_y + radiuso * calc.sin(angulo),
      ))
    }
    punktoj
  }
  // Verda brilo de la stelo
  #place(
    top + left,
    dx: 262.6pt - 34pt,
    dy: 210.1pt - 34pt,
    circle(
      radius: 34pt,
      fill: gradient.radial(
        rgb("#86efac").transparentize(30%),
        rgb("#22c55e").transparentize(100%),
        center: (50%, 50%),
        radius: 55%,
      ),
    ),
  )
  #place(
    top + left,
    dx: 262.6pt - 18pt,
    dy: 210.1pt - 18pt,
    circle(
      radius: 18pt,
      fill: gradient.radial(
        rgb("#bbf7d0").transparentize(45%),
        rgb("#4ade80").transparentize(100%),
        center: (50%, 50%),
        radius: 55%,
      ),
    ),
  )
  // La stelo mem
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: gradient.linear(
        rgb("#f0fff7"),
        rgb("#86efac"),
        rgb("#22c55e"),
        angle: 145deg,
      ),
      stroke: (paint: rgb("#d1fae5").transparentize(20%), thickness: 1.5pt, join: "round"),
      ..stelo(262.6pt, 210.1pt, 15.5pt, 6.4pt),
    ),
  )
  // a
  #let a_cx = 310.9pt
  #let a_cy = 272.4pt
  #let a_rx = 20.5pt
  #let a_ry = 30.3pt
  #let k = 0.5523
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: streko,
      curve.move((a_cx, a_cy - a_ry)),
      curve.cubic((a_cx + a_rx * k, a_cy - a_ry), (a_cx + a_rx, a_cy - a_ry * k), (a_cx + a_rx, a_cy)),
      curve.cubic((a_cx + a_rx, a_cy + a_ry * k), (a_cx + a_rx * k, a_cy + a_ry), (a_cx, a_cy + a_ry)),
      curve.cubic((a_cx - a_rx * k, a_cy + a_ry), (a_cx - a_rx, a_cy + a_ry * k), (a_cx - a_rx, a_cy)),
      curve.cubic((a_cx - a_rx, a_cy - a_ry * k), (a_cx - a_rx * k, a_cy - a_ry), (a_cx, a_cy - a_ry)),
    ),
  )
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    curve(
      fill: none,
      stroke: streko,
      curve.move((331.4pt, 242.1pt)),
      curve.line((331.4pt, 302.8pt)),
    ),
  )

]

#place(top + left, mikerno)
