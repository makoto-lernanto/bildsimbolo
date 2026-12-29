// Nunonto — «nun» (la centra punkto) + «‑onto» (la estonteco).
// Kvin koloraj grajnoj ĉirkaŭ la nuna punkto estas la kvin projektoj;
// la malfermita orbito finiĝas per sago antaŭen.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let gradoj_al_radianoj(angulo_gradoj) = angulo_gradoj * calc.pi / 180

// Glata cirkla arko per kurbaj segmentoj.
#let arko(centro_x, centro_y, radiuso, angulo_a, angulo_b, peniko) = {
  let nombro_da_segmentoj = 16
  let segmentoj = ()
  segmentoj.push(
    curve.move((
      centro_x + radiuso * calc.cos(gradoj_al_radianoj(angulo_a)),
      centro_y + radiuso * calc.sin(gradoj_al_radianoj(angulo_a)),
    )),
  )
  let paŝo = (angulo_b - angulo_a) / nombro_da_segmentoj
  for indekso in range(nombro_da_segmentoj) {
    let grado_0 = angulo_a + indekso * paŝo
    let grado_1 = grado_0 + paŝo
    let radiano_0 = gradoj_al_radianoj(grado_0)
    let radiano_1 = gradoj_al_radianoj(grado_1)
    let faktoro = 4 / 3 * calc.tan((radiano_1 - radiano_0) / 4)
    let punkto_0 = (
      centro_x + radiuso * calc.cos(radiano_0),
      centro_y + radiuso * calc.sin(radiano_0),
    )
    let punkto_1 = (
      centro_x + radiuso * calc.cos(radiano_1),
      centro_y + radiuso * calc.sin(radiano_1),
    )
    let regpunkto_1 = (
      punkto_0.at(0) - faktoro * radiuso * calc.sin(radiano_0),
      punkto_0.at(1) + faktoro * radiuso * calc.cos(radiano_0),
    )
    let regpunkto_2 = (
      punkto_1.at(0) + faktoro * radiuso * calc.sin(radiano_1),
      punkto_1.at(1) - faktoro * radiuso * calc.cos(radiano_1),
    )
    segmentoj.push(curve.cubic(regpunkto_1, regpunkto_2, punkto_1))
  }
  curve(fill: none, stroke: peniko, ..segmentoj)
}

#let nunonto = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#0b1024"),
    rgb("#182454"),
    rgb("#0c1328"),
    angle: 150deg,
  ),
)[
  // Malvarma blua brilo malantaŭ la orbito
  #place(
    top + left,
    dx: 256pt - 185pt,
    dy: 256pt - 185pt,
    circle(
      radius: 185pt,
      fill: gradient.radial(
        rgb("#4a63d8").transparentize(50%),
        rgb("#4a63d8").transparentize(100%),
        center: (50%, 50%),
        radius: 60%,
      ),
    ),
  )

  // Malfermita orbito: la estonteco estas malferma
  #let centro_x = 256pt
  #let centro_y = 256pt
  #let radiuso = 164pt
  #let angulo_a = -27
  #let angulo_b = 297
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    arko(
      centro_x,
      centro_y,
      radiuso,
      angulo_a,
      angulo_b,
      (
        paint: gradient.linear(
          rgb("#fff2c4"),
          rgb("#ffd166"),
          rgb("#ffb86b"),
          angle: 120deg,
        ),
        thickness: 11pt,
        cap: "round",
      ),
    ),
  )

  // Sago ĉe la fino de la orbito
  #let radiano_fino = gradoj_al_radianoj(angulo_b)
  #let punkto_fino = (
    centro_x + radiuso * calc.cos(radiano_fino),
    centro_y + radiuso * calc.sin(radiano_fino),
  )
  #let tangento = (-calc.sin(radiano_fino), calc.cos(radiano_fino))
  #let radialo = (calc.cos(radiano_fino), calc.sin(radiano_fino))
  #place(
    top + left,
    dx: 0pt,
    dy: 0pt,
    polygon(
      fill: gradient.linear(rgb("#fff2c4"), rgb("#ffb86b"), angle: 120deg),
      (
        punkto_fino.at(0) + tangento.at(0) * 34pt,
        punkto_fino.at(1) + tangento.at(1) * 34pt,
      ),
      (
        punkto_fino.at(0) + radialo.at(0) * 22pt,
        punkto_fino.at(1) + radialo.at(1) * 22pt,
      ),
      (
        punkto_fino.at(0) - radialo.at(0) * 22pt,
        punkto_fino.at(1) - radialo.at(1) * 22pt,
      ),
    ),
  )

  // Kvin grajnoj sur la orbito — la kvin projektoj
  #let grajnoj = (
    (5.4, rgb("#ff9e64")),
    (67.0, rgb("#ff6b8a")),
    (128.5, rgb("#b085ff")),
    (190.1, rgb("#5eead4")),
    (251.6, rgb("#a7f3a0")),
  )
  #for (angulo, koloro) in grajnoj {
    let radiano = gradoj_al_radianoj(angulo)
    let koordinato_x = centro_x + radiuso * calc.cos(radiano)
    let koordinato_y = centro_y + radiuso * calc.sin(radiano)
    // Mola halo
    place(
      top + left,
      dx: koordinato_x - 34pt,
      dy: koordinato_y - 34pt,
      circle(radius: 34pt, fill: koloro.transparentize(78%)),
    )
    // La grajno
    place(
      top + left,
      dx: koordinato_x - 22pt,
      dy: koordinato_y - 22pt,
      circle(
        radius: 22pt,
        fill: gradient.linear(
          koloro.lighten(35%),
          koloro,
          angle: 145deg,
        ),
      ),
    )
    // Fajna brilo
    place(
      top + left,
      dx: koordinato_x - 11pt,
      dy: koordinato_y - 13pt,
      circle(radius: 6pt, fill: rgb("#ffffff").transparentize(35%)),
    )
  }

  // La centra «nun»: ora koro kun spirala pulso
  #place(
    top + left,
    dx: centro_x - 64pt,
    dy: centro_y - 64pt,
    circle(
      radius: 64pt,
      stroke: (paint: rgb("#9fb6ff").transparentize(60%), thickness: 4pt),
    ),
  )
  #place(
    top + left,
    dx: centro_x - 40pt,
    dy: centro_y - 40pt,
    circle(
      radius: 40pt,
      fill: gradient.radial(
        rgb("#fffbe6"),
        rgb("#ffd166"),
        rgb("#ff9d47"),
        center: (42%, 35%),
        radius: 80%,
      ),
    ),
  )
  #place(
    top + left,
    dx: centro_x - 12pt,
    dy: centro_y - 16pt,
    circle(radius: 12pt, fill: rgb("#ffffff").transparentize(25%)),
  )
]

#place(top + left, nunonto)
