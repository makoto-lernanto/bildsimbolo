# Bildsimbolo

La bildsimboloj de la projektoj en `nunonto/`, ĉiuj desegnitaj per puraj
enkonstruitaj vektoraj formoj de Typst (sen bitmapo, sen ekstera tiparo kaj
sen `image()`). Ĉiu simbolo estas 512 × 512 pt kanvaso kun rondecaj anguloj
kaj travidebla fono; ĝi povas esti eksportita rekte al PNG, SVG aŭ PDF. La
SVG-dosieroj jam estas generitaj apud la fontoj.

| Projekto | Ideo de la simbolo |
| --- | --- |
| `nunonto` | `nun` (la nuna momento) + `-onto` (la estonteco): ora lumero de «nun» en la centro, kvin koloraj grajnoj por la kvin subprojektoj; malfermita orbito finiĝas per sago al la estonteco. |
| `horizonto` | `horizonto`: cifereca horizonto — suno el koncentraj arkoj kun skanaj linioj super neona perspektiva krado; la suna duondisko ankaŭ memorigas pri la esperanta finaĵo `-o`. |
| `lumo` | `lumo`: lumanta mozaiko el 8 × 8 rastrumaj ĉeloj, kiu montras kaj la lumon kaj la entjeran rastrumilon Lumon. |
| `mikerno` | `mi` (mi) + `kerno` (kerno/semo): cifereca kernsemo — heksagona procesoro kun la geometria vorto `mia` («my»), kies punkto super la `i` estas la brilanta verda stelo de Esperanto, ĉirkaŭita de cirkvitaj kondukiloj kaj kontaktpunktoj. |
| `vendredo` | `vendredo`: cifereca HUD-kalendaro kun sep kolumnoj de la semajno; la kvina, brila kolumno portas la stelon de Venuso — vendredo estas la kvina tago kaj la tago de Venuso. |
| `versio` | `versio`: versigrafeo kun ĉefa branĉo, flanka branĉo, komitaj nodoj kaj etikedo; la tuta formo ankaŭ sugestas la inicialon `V`. |

## Mikerno — versio 1.0

En `mikerno`, la punkto super la litero `i` de `mia` estas la brilanta verda
stelo de Esperanto. `mia` estas la esperanta vorto por «my»: la simbolo ligas
«mia» kun «kerno» — Mia Kerno, «my kernel».

> 世界语是充满理想主义的伟大发明，谨向柴门霍夫博士致敬，我们都是“希望者”。

> Esperanto estas granda inventaĵo plena de idealismo. Omaĝe al D-ro Zamenhof — ni ĉiuj estas «esperantoj».

## Kompilado

```sh
# PNG (512 × 512 px ĉe 72 ppi)
typst compile mikerno/mikerno.typ mikerno/mikerno.png --ppi 72

# SVG / PDF
typst compile mikerno/mikerno.typ mikerno/mikerno.svg
typst compile mikerno/mikerno.typ mikerno/mikerno.pdf
```

Kompili ĉiujn simbolojn samtempe:

```sh
for p in nunonto horizonto lumo mikerno vendredo versio; do
  typst compile "$p/$p.typ" "$p/$p.png" --ppi 144
done
```
