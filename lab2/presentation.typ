#import "@preview/touying:0.6.1": *
#import themes.university: *
#import "@preview/cetz:0.4.2"

#show: university-theme.with(
  aspect-ratio: "16-9",
  align: horizon,
  config-info(
    title: [Дидактичний процес в інженерній педагогіці],
    author: [Панченко С. В., ІП-51мн],
    date: datetime(year: 2026, month: 9, day: 15),
  ),
)

#set text(font: "Liberation Sans", size: 22pt, lang: "uk")
#set par(justify: true)

// ---------- допоміжні стилі для cetz ----------
#let node-fill = rgb("#eef3fb")
#let node-stroke = rgb("#2f5fa8")
#let accent = rgb("#c0392b")

// ============================================================
== Дидактичний процес в інженерній педагогіці

#slide[
  #align(center)[
    #v(1fr)
    #cetz.canvas({
      import cetz.draw: *
      circle((-3.2, 0), radius: 1.5, fill: node-fill, stroke: node-stroke)
      content((-3.2, 0), align(center)[*Знати*\ теорію])
      circle((3.2, 0), radius: 1.5, fill: node-fill, stroke: node-stroke)
      content((3.2, 0), align(center)[*Уміти\ діяти*])
      line((-1.6, 0), (1.6, 0), mark: (end: ">"), stroke: 2pt + accent)
      content((0, 0.8), text(fill: accent, weight: "bold", size: 14pt)[engineering\ competence])
    })
    #v(0.5fr)
    #text(size: 20pt, style: "italic")[
      Як перетворити навчальний зміст на здатність розв'язувати\
      реальну інженерну проблему?
    ]
    #v(1fr)
  ]
]

== Що таке дидактичний процес

#slide[
  #grid(columns: (1.1fr, 1fr), gutter: 2em)[
    - Спроєктована, циклічно регульована взаємодія
    - Через зміст, діяльність і оцінювання студент
      *набуває та демонструє* заплановані результати навчання
    - Ядро — *constructive alignment* (Biggs, 1996)
  ][
    #cetz.canvas({
      import cetz.draw: *
      let a = (0, 3.2)
      let b = (-3.4, -1.4)
      let c = (3.4, -1.4)
      circle(a, radius: 1.4, fill: node-fill, stroke: node-stroke)
      content(a, text(size: 15pt, weight: "bold")[Outcomes])
      circle(b, radius: 1.4, fill: node-fill, stroke: node-stroke)
      content(b, text(size: 15pt, weight: "bold")[Activities])
      circle(c, radius: 1.4, fill: node-fill, stroke: node-stroke)
      content(c, text(size: 15pt, weight: "bold")[Assessment])
      line((-0.6, 2.1), (-2.6, -0.5), mark: (end: ">", start: ">"), stroke: 1.6pt + accent)
      line((-2.0, -1.4), (2.0, -1.4), mark: (end: ">", start: ">"), stroke: 1.6pt + accent)
      line((2.6, -0.5), (0.6, 2.1), mark: (end: ">", start: ">"), stroke: 1.6pt + accent)
    })
  ]
]

== Outcome і компетентність

#slide[
  #grid(columns: (1fr, 1.1fr), gutter: 2em)[
    #cetz.canvas({
      import cetz.draw: *
      circle((0, 0), radius: 3.1, fill: node-fill, stroke: node-stroke)
      content((0, 2.35), text(size: 13pt, weight: "bold")[Компетентність])
      circle((0, -0.4), radius: 1.55, fill: rgb("#2f5fa8"), stroke: none)
      content((0, -0.4), box(width: 2.6cm, align(center, text(fill: white, size: 12pt, weight: "bold")[Результат\ навчання])))
    })
  ][
    - *Компетентність* — на що взагалі здатний випускник (динамічна комбінація знань, умінь, цінностей)
    - *Результат навчання* — що конкретно студент демонструє після дисципліни чи модуля
    - *Критерій оцінювання* — за якими ознаками визнаємо, що результат досягнуто
    - Закон України «Про освіту»: результати навчання мають бути *identifiable, planned, assessable, demonstrable*
  ]
]

== Ієрархія рівнів процесу

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let levels = (
        ([Нормативно-стратегічний], [стандарти, професія, роботодавці], 4.8, 9.5),
        ([Проєктувальний], [дисципліна, activities, assessment plan], 2.6, 8),
        ([Операційний], [заняття, лабораторії, проєкти], 0.4, 6.5),
        ([Контрольно-адаптивний], [evidence, feedback, покращення], -1.8, 5),
      )
      for (i, (title, sub, y, w)) in levels.enumerate() {
        rect((-w/2, y - 0.85), (w/2, y + 0.85), fill: node-fill, stroke: node-stroke)
        content((0, y + 0.3), text(size: 15pt, weight: "bold")[#title])
        content((0, y - 0.35), text(size: 12pt)[#sub])
      }
      line((6.2, 4.8), (6.2, -1.8), mark: (end: ">", start: ">"), stroke: 1.4pt + accent)
      content((7.5, 1.5), rotate: -90deg, text(size: 13pt, fill: accent)[дані ↔ коригування])
    })
  ]
]

== Повний цикл дидактичного процесу

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let r = 3.4
      let labels = ([Аналіз], [Результати], [Зміст], [Діяльність], [Оцінювання], [Feedback,\ покращення])
      let n = labels.len()
      let pts = ()
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        pts.push(p)
      }
      for i in range(n) {
        circle(pts.at(i), radius: 1.15, fill: node-fill, stroke: node-stroke)
        content(pts.at(i), align(center, text(size: 13pt)[#labels.at(i)]))
      }
      for i in range(n) {
        line(pts.at(i), pts.at(calc.rem(i + 1, n)), mark: (end: ">"), stroke: 1.4pt + node-stroke)
      }
      // формувальний feedback: Оцінювання -> Діяльність
      bezier(pts.at(4), pts.at(3), (0, -0.4), mark: (end: ">"), stroke: 1.6pt + accent)
      // макропетля: Feedback/покращення -> Результати
      bezier(pts.at(5), pts.at(1), (0, 0.3), mark: (end: ">"), stroke: 1.6pt + accent)
    })
  ]
]

== Зміст інженерної освіти (EUR-ACE)

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let labels = (
        [Knowledge], [Analysis], [Design], [Investigation],
        [Practice], [Judgement], [Teamwork], [Lifelong\ learning],
      )
      let n = labels.len()
      circle((0, 0), radius: 1.3, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), align(center, text(fill: white, weight: "bold", size: 12pt)[Engineering\ competence]))
      let r = 3.6
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        circle(p, radius: 1.05, fill: node-fill, stroke: node-stroke)
        content(p, align(center, text(size: 12pt)[#labels.at(i)]))
        line((1.3 * calc.cos(ang), 1.3 * calc.sin(ang)), (p.at(0) * 0.72, p.at(1) * 0.72), stroke: 0.8pt + node-stroke)
      }
    })
  ]
]

== Лабораторія та безпека

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let lab = ([problem], [hypothesis], [plan], [measure], [analyse], [conclude])
      let n = lab.len()
      let xw = 2.5
      let x0 = -xw * (n - 1) / 2
      for (i, l) in lab.enumerate() {
        let x = x0 + i * xw
        rect((x - 1.1, 0.5), (x + 1.1, 1.3), fill: node-fill, stroke: node-stroke)
        content((x, 0.9), text(size: 12pt)[#l])
        if i < n - 1 {
          line((x + 1.1, 0.9), (x + xw - 1.1, 0.9), mark: (end: ">"), stroke: 1.2pt + node-stroke)
        }
      }
      let safety = ([hazard], [risk], [control], [verify])
      let m = safety.len()
      let sxw = 2.4
      let sx0 = -sxw * (m - 1) / 2
      for (i, l) in safety.enumerate() {
        let x = sx0 + i * sxw
        rect((x - 0.95, -1.7), (x + 0.95, -0.9), fill: rgb("#fbe9e7"), stroke: accent)
        content((x, -1.3), text(size: 13pt, fill: accent)[#l])
        if i < m - 1 {
          line((x + 0.95, -1.3), (x + sxw - 0.95, -1.3), mark: (end: ">"), stroke: 1.2pt + accent)
        }
      }
      line((x0, -0.9), (x0, 0.5), mark: (end: ">"), stroke: 1.4pt + accent)
    })
  ]
  #v(0.3em)
  #align(center, text(size: 16pt, style: "italic")[
    Безпека вбудована в планування й перевірку, а не окремий вступний інструктаж
  ])
]

== Методи навчання: PBL і CDIO

#slide[
  #grid(columns: (1fr, 1fr), gutter: 2em)[
    - Немає «одного найкращого методу» — метод підбирається під результат
    - Активне навчання (Freeman et al., 2014): *+0,47 SD*, нижча частка невдач
    - *CDIO* інтегрує весь життєвий цикл інженерного продукту в один проєкт
  ][
    #cetz.canvas({
      import cetz.draw: *
      let conceive = (-1.6, 1.6)
      let design = (1.6, 1.6)
      let implement = (1.6, -1.6)
      let operate = (-1.6, -1.6)
      for (p, l) in ((conceive, [Conceive]), (design, [Design]), (implement, [Implement]), (operate, [Operate])) {
        circle(p, radius: 1.15, fill: node-fill, stroke: node-stroke)
        content(p, text(size: 13pt)[#l])
      }
      line((-0.5, 1.6), (0.5, 1.6), mark: (end: ">"), stroke: 1.6pt + accent)
      line((1.6, 0.5), (1.6, -0.5), mark: (end: ">"), stroke: 1.6pt + accent)
      line((0.5, -1.6), (-0.5, -1.6), mark: (end: ">"), stroke: 1.6pt + accent)
      line((-1.6, -0.5), (-1.6, 0.5), mark: (end: ">"), stroke: 1.6pt + accent)
    })
  ]
]

== Оцінювання як система доказів

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let levels = (
        ([Diagnostic], 5.4, -3.75),
        ([Formative], 4.8, -2.25),
        ([Practical], 4.2, -0.75),
        ([Project], 3.6, 0.75),
        ([Summative], 3.2, 2.25),
        ([Reflective], 2.8, 3.75),
      )
      for (i, (label, w, y)) in levels.enumerate() {
        rect((-w/2, y - 0.65), (w/2, y + 0.65), fill: node-fill, stroke: node-stroke)
        content((0, y), text(size: 14pt)[#label])
      }
      bezier((2.6, 2.25), (-2.6, -2.25), (0, 5.2), mark: (end: ">"), stroke: 1.6pt + accent)
      content((0, 5.7), text(size: 13pt, fill: accent)[formative feedback loop])
    })
  ]
  #v(0.3em)
  #align(center, text(size: 16pt, style: "italic")[
    Оцінювання — частина навчання, а не лише його підсумок
  ])
]

== Висновок

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let r = 3.2
      let labels = ([Outcome], [Activity], [Evidence], [Feedback], [Improve#linebreak()ment])
      let n = labels.len()
      let pts = ()
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        pts.push((r * calc.cos(ang), r * calc.sin(ang)))
      }
      for i in range(n) {
        circle(pts.at(i), radius: 1.25, fill: rgb("#2f5fa8"), stroke: none)
        content(pts.at(i), align(center, text(fill: white, size: 13pt, weight: "bold")[#labels.at(i)]))
      }
      for i in range(n) {
        line(pts.at(i), pts.at(calc.rem(i + 1, n)), mark: (end: ">"), stroke: 2pt + accent)
      }
    })
    #v(0.6em)
    #text(size: 18pt, style: "italic")[
      Якість визначає не обсяг викладеного матеріалу, а доказова\
      відповідність між тим, що студент має вміти, що він робить\
      і що реально демонструє
    ]
  ]
]
