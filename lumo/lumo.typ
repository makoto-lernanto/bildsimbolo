// Lumo — lumo rastrumita kiel mozaiko da pikseloj.
// La ŝtuparo de la kvadratoj memorigas pri la entjera rastrumilo.
#set page(width: 512pt, height: 512pt, margin: 0pt, fill: none)

#let lumo = block(
  width: 512pt,
  height: 512pt,
  radius: 112pt,
  clip: true,
  fill: gradient.linear(
    rgb("#1b123c"),
    rgb("#2a1b5e"),
    rgb("#17102f"),
    angle: 150deg,
  ),
)[
  // Kvadrata kradvando
  #place(
    top + left,
    dx: 40pt,
    dy: 40pt,
    rect(
      width: 432pt,
      height: 432pt,
      radius: 72pt,
      fill: gradient.radial(
        rgb("#7b4de0").transparentize(40%),
        rgb("#7b4de0").transparentize(100%),
        center: (50%, 50%),
        radius: 65%,
      ),
    ),
  )

  // Okcela kradvando: 8×8 rastrumaj ĉeloj
  // Niveloj: 0 malplena, 1 malhela, 2 viola, 3 oranĝa, 4 ora, 5 blanka
  #let niveloj = (
    (0, 0, 1, 2, 2, 1, 0, 0),
    (0, 1, 2, 3, 3, 2, 1, 0),
    (1, 2, 3, 4, 4, 3, 2, 1),
    (2, 3, 4, 5, 5, 4, 3, 2),
    (2, 3, 4, 5, 5, 4, 3, 2),
    (1, 2, 3, 4, 4, 3, 2, 1),
    (0, 1, 2, 3, 3, 2, 1, 0),
    (0, 0, 1, 2, 2, 1, 0, 0),
  )
  #let koloroj = (
    rgb("#33246b"),
    rgb("#6a45c8"),
    rgb("#c05be0"),
    rgb("#ff8f5c"),
    rgb("#ffd166"),
    rgb("#fffbe6"),
  )

  #let ĉelo = 42pt
  #let interspaco = 8pt
  #let origino = (512pt - (8 * ĉelo + 7 * interspaco)) / 2

  #for (vica_indekso, vico) in niveloj.enumerate() {
    for (kolumna_indekso, nivelo) in vico.enumerate() {
      let koordinato_x = origino + kolumna_indekso * (ĉelo + interspaco)
      let koordinato_y = origino + vica_indekso * (ĉelo + interspaco)
      place(
        top + left,
        dx: koordinato_x,
        dy: koordinato_y,
        rect(
          width: ĉelo,
          height: ĉelo,
          radius: 11pt,
          fill: koloroj.at(nivelo),
          stroke: if nivelo >= 4 { (paint: rgb("#ffffff").transparentize(70%), thickness: 1.5pt) } else { none },
        ),
      )
    }
  }

  // Kvar malgrandaj sparkoj ĉirkaŭ la koro
  #let sparko(koordinato_x, koordinato_y, grandeco, travidebleco) = place(
    top + left,
    dx: koordinato_x - grandeco / 2,
    dy: koordinato_y - grandeco / 2,
    rotate(
      45deg,
      rect(
        width: grandeco,
        height: grandeco,
        radius: grandeco * 0.22,
        fill: rgb("#fff4b8").transparentize(travidebleco),
      ),
    ),
  )
  #sparko(100pt, 256pt, 17pt, 20%)
  #sparko(412pt, 256pt, 17pt, 20%)
  #sparko(256pt, 100pt, 17pt, 20%)
  #sparko(256pt, 412pt, 17pt, 20%)
]

#place(top + left, lumo)
