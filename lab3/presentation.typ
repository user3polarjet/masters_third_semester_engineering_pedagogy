#import "@preview/touying:0.6.1": *
#import themes.university: *
#import "@preview/cetz:0.4.2"

#show: university-theme.with(
  aspect-ratio: "16-9",
  align: horizon,
  config-info(
    title: [Типи лекцій: призначення та особливості],
    author: [Панченко С. В., ІП-51мн],
    date: datetime(year: 2026, month: 10, day: 11),
  ),
)

#set text(font: "Liberation Sans", size: 22pt, lang: "uk")
#set par(justify: true)

// ---------- допоміжні стилі для cetz ----------
#let node-fill = rgb("#eef3fb")
#let node-stroke = rgb("#2f5fa8")
#let accent = rgb("#c0392b")

// обрізає відрізок p1–p2 так, щоб він починався й закінчувався
// на межі кіл радіусів r1/r2, а не в їхніх центрах —
// інакше вістря стрілки ховається під заливкою кола
#let shrink(p1, p2, r1, r2) = {
  let dx = p2.at(0) - p1.at(0)
  let dy = p2.at(1) - p1.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  (
    (p1.at(0) + ux * r1, p1.at(1) + uy * r1),
    (p2.at(0) - ux * r2, p2.at(1) - uy * r2),
  )
}

// ============================================================
== Типи лекцій: призначення та особливості

#slide[
  #align(center)[
    #v(1fr)
    #cetz.canvas({
      import cetz.draw: *
      circle((0, 0), radius: 1.5, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), text(fill: white, weight: "bold", size: 14pt)[Лекція])
      let outer = (
        ([Інформа-#linebreak()ційна], -3.8, 1.9),
        ([Проблемна], 3.8, 1.9),
        ([Візуалі-#linebreak()зація], -3.8, -1.9),
        ([Консуль-#linebreak()тація], 3.8, -1.9),
      )
      for (label, x, y) in outer {
        circle((x, y), radius: 1.45, fill: node-fill, stroke: node-stroke)
        content((x, y), align(center, text(size: 10.5pt)[#label]))
        let (s, e) = shrink((0, 0), (x, y), 1.5, 1.45)
        line(s, e, stroke: 0.9pt + node-stroke)
      }
    })
    #v(0.5fr)
    #text(size: 20pt, style: "italic")[
      Лекція — не монолог, а сімейство дидактичних форм
    ]
    #v(1fr)
  ]
]

== Що таке лекція як дидактична форма

#slide[
  #grid(columns: (1fr, 1.1fr), gutter: 2em)[
    - Систематизований виклад змісту, що формує *орієнтовну основу* для самостійного опрацювання
    - Виконує кілька функцій одночасно, а не лише передає інформацію
    - Належить до операційного рівня дидактичного процесу
  ][
    #cetz.canvas({
      import cetz.draw: *
      circle((0, 0), radius: 1.3, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), text(fill: white, size: 11pt, weight: "bold")[Лекція])
      let labels = (
        [Інформаційна], [Орієнтовна], [Роз'яснювальна], [Виховна], [Стимулювальна],
      )
      let n = labels.len()
      let r = 3.6
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        rect((p.at(0) - 1.6, p.at(1) - 0.55), (p.at(0) + 1.6, p.at(1) + 0.55), fill: node-fill, stroke: node-stroke)
        content(p, text(size: 10.5pt)[#labels.at(i)])
        let (s, e) = shrink((0, 0), p, 1.3, 0.75)
        line(s, e, stroke: 0.8pt + node-stroke)
      }
    })
  ]
]

== Дві осі класифікації

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      line((-6.4, 0), (6.4, 0), mark: (end: ">"), stroke: 1.4pt + node-stroke)
      content((0, -0.8), text(size: 12pt)[за місцем у курсі])
      let stages = (
        ([Вступна], -5.3, 0.95),
        ([Інформаційна], -2.5, 1.5),
        ([Оглядова], 1.7, 1.05),
        ([Підсумкова], 4.7, 1.25),
      )
      for (label, x, hw) in stages {
        circle((x, 0), radius: 0.15, fill: accent, stroke: none)
        rect((x - hw, 0.4), (x + hw, 1.2), fill: node-fill, stroke: node-stroke)
        content((x, 0.8), text(size: 11pt)[#label])
      }
      line((0, -2.3), (0, 2.6), mark: (end: ">"), stroke: 1.4pt + accent)
      content((1.9, -2.1), text(size: 12pt, fill: accent)[монологічна])
      content((1.7, 2.4), text(size: 12pt, fill: accent)[активна форма])
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    Дві незалежні осі комбінуються: підсумкова лекція може бути\
    побудована як лекція-консультація
  ])
]

== Вступна лекція

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      rect((-4.6, -1.0), (-2.2, 1.0), fill: rgb("#2f5fa8"), stroke: none)
      content((-3.4, 0), align(center, text(fill: white, size: 12pt, weight: "bold")[Вступна\ лекція]))
      let themes = ([Тема 1], [Тема 2], [Тема 3], [Тема 4])
      let n = themes.len()
      let xw = 1.9
      let x0 = -0.3
      for (i, l) in themes.enumerate() {
        let x = x0 + i * xw
        rect((x, -0.55), (x + 1.5, 0.55), fill: node-fill, stroke: node-stroke)
        content((x + 0.75, 0), text(size: 11pt)[#l])
        if i < n - 1 {
          line((x + 1.5, 0), (x + xw, 0), mark: (end: ">"), stroke: 1.2pt + node-stroke)
        }
      }
      line((-2.2, 0), (-0.3, 0), mark: (end: ">"), stroke: 1.6pt + accent)
    })
  ]
  #v(0.3em)
  #align(center, text(size: 16pt, style: "italic")[
    Орієнтовна основа курсу: місце дисципліни, структура, вимоги, мотивація
  ])
]

== Інформаційна (традиційна) лекція

#slide[
  #grid(columns: (1fr, 1fr), gutter: 1em)[
    - Послідовний монологічний виклад: означення, закони, стандартизовані процедури
    - Добре підходить для *фундаментальних понять*
    - Добре передає факти, гірше — розвиває мислення (Bligh, 2000)
  ][
    #cetz.canvas({
      import cetz.draw: *
      circle((-1.8, 0), radius: 1.5, fill: node-fill, stroke: node-stroke)
      content((-1.8, 0), align(center, text(size: 13pt)[*Викладач*]))
      circle((1.8, 0), radius: 1.5, fill: node-fill, stroke: node-stroke)
      content((1.8, 0), align(center, text(size: 11.5pt)[*Студент*\ конспектує]))
      let (s, e) = shrink((-1.8, 0), (1.8, 0), 1.5, 1.5)
      line(s, e, mark: (end: ">"), stroke: 2pt + accent)
    })
  ]
]

== Оглядова та підсумкова лекції

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let themes = (
        ([Тема 1], -3.6, 2.2),
        ([Тема 2], 0, 2.6),
        ([Тема 3], 3.6, 2.2),
        ([Тема 4], -2.0, 1.0),
        ([Тема 5], 2.0, 1.0),
      )
      let hub = (0, -0.9)
      for (label, x, y) in themes {
        rect((x - 1.0, y - 0.5), (x + 1.0, y + 0.5), fill: node-fill, stroke: node-stroke)
        content((x, y), text(size: 11pt)[#label])
        let (s, e) = shrink((x, y), hub, 0.75, 1.3)
        line(s, e, stroke: 0.9pt + node-stroke)
      }
      circle(hub, radius: 1.3, fill: rgb("#2f5fa8"), stroke: none)
      content(hub, align(center, text(fill: white, size: 11pt, weight: "bold")[Огляд /\ підсумок]))
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    Оглядова — міжтемні зв'язки перед контролем; підсумкова — узагальнення курсу й зв'язок з професією
  ])
]

== Проблемна лекція

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let nodes = (
        ([Суперечність /\ проблема], -4.2),
        ([Гіпотези,\ аналіз\ разом], 0),
        ([Висновок], 4.2),
      )
      for (label, x) in nodes {
        circle((x, 0), radius: 1.5, fill: node-fill, stroke: node-stroke)
        content((x, 0), align(center, text(size: 12pt)[#label]))
      }
      let (s1, e1) = shrink((-4.2, 0), (0, 0), 1.5, 1.5)
      line(s1, e1, mark: (end: ">"), stroke: 1.6pt + accent)
      let (s2, e2) = shrink((0, 0), (4.2, 0), 1.5, 1.5)
      line(s2, e2, mark: (end: ">"), stroke: 1.6pt + accent)
    })
  ]
  #v(0.3em)
  #align(center, text(size: 16pt, style: "italic")[
    Студент — співдослідник, а не отримувач готового знання
  ])
]

== Лекція-візуалізація та лекція вдвох

#slide[
  #grid(columns: (1fr, 1fr), gutter: 2.5em)[
    #align(center)[
      #cetz.canvas({
        import cetz.draw: *
        rect((-1.9, -0.8), (1.9, 0.8), fill: node-fill, stroke: node-stroke)
        content((0, 0), text(size: 12pt)[схема / анімація])
        content((0, 1.6), text(size: 11pt, fill: accent, style: "italic")[коментар викладача])
        line((0, 1.3), (0, 0.85), mark: (end: ">"), stroke: 1.2pt + accent)
      })
      #text(size: 13pt)[*Візуалізація*]
    ]
  ][
    #align(center)[
      #cetz.canvas({
        import cetz.draw: *
        circle((-1.6, 1.3), radius: 1.15, fill: node-fill, stroke: node-stroke)
        content((-1.6, 1.3), align(center, text(size: 10pt)[Викладач\ 1]))
        circle((1.6, 1.3), radius: 1.15, fill: node-fill, stroke: node-stroke)
        content((1.6, 1.3), align(center, text(size: 10pt)[Викладач\ 2]))
        let (s, e) = shrink((-1.6, 1.3), (1.6, 1.3), 1.15, 1.15)
        line(s, e, mark: (end: ">", start: ">"), stroke: 1.4pt + accent)
        rect((-2.1, -1.3), (2.1, -0.5), fill: node-fill, stroke: node-stroke)
        content((0, -0.9), text(size: 11pt)[Студенти])
        let (s1, e1) = shrink((-1.6, 1.3), (0, -0.5), 1.15, 0)
        line(s1, e1, stroke: 0.9pt + node-stroke)
        let (s2, e2) = shrink((1.6, 1.3), (0, -0.5), 1.15, 0)
        line(s2, e2, stroke: 0.9pt + node-stroke)
      })
      #text(size: 13pt)[*Лекція вдвох*]
    ]
  ]
]

== Запланована помилка та прес-конференція

#slide[
  #grid(columns: (1fr, 1fr), gutter: 2.5em)[
    #align(center)[
      #cetz.canvas({
        import cetz.draw: *
        rect((-2.0, -0.8), (2.0, 0.8), fill: rgb("#fbe9e7"), stroke: accent)
        content((0, 0.2), text(size: 11pt)[виклад теми...])
        content((0, -0.3), text(size: 11pt, fill: accent, weight: "bold")[⚠ помилка])
        // лупа: лінза впритул до блоку з помилкою, ручка стирчить назовні —
        // щоб було зрозуміло, що це "пошук помилки", а не випадкове коло
        circle((2.75, -0.3), radius: 0.5, stroke: 1.6pt + node-stroke, fill: node-fill)
        line((3.1, -0.65), (3.65, -1.2), stroke: 2.2pt + node-stroke)
      })
      #text(size: 13pt)[*Заплановані помилки*]
    ]
  ][
    #align(center)[
      #cetz.canvas({
        import cetz.draw: *
        let qs = ((-2.1, 1.4), (0, 1.7), (2.1, 1.4))
        for q in qs {
          circle(q, radius: 0.55, fill: node-fill, stroke: node-stroke)
          content(q, text(size: 9pt)[?])
        }
        rect((-1.9, -1.1), (1.9, -0.1), fill: node-fill, stroke: node-stroke)
        content((0, -0.6), align(center, text(size: 10.5pt)[структурована\ відповідь]))
        for q in qs {
          let (s, e) = shrink(q, (0, -0.1), 0.55, 0)
          line(s, e, mark: (end: ">"), stroke: 1.1pt + node-stroke)
        }
      })
      #text(size: 13pt)[*Прес-конференція*]
    ]
  ]
]

== Чому самого монологу недостатньо

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      rect((-2.6, 0), (-0.6, 1.6), fill: node-fill, stroke: node-stroke)
      content((-1.6, -0.5), text(size: 12pt)[традиційна\ лекція])
      rect((0.6, 0), (2.6, 3.2), fill: rgb("#2f5fa8"), stroke: none)
      content((1.6, -0.5), text(size: 12pt)[активні\ форми])
      content((1.6, 3.6), text(fill: accent, size: 13pt, weight: "bold")[+0,47 SD])
      line((-3.2, 0), (3.4, 0), stroke: 1.2pt + node-stroke)
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    Lecture добре передає факти (Bligh, 2000); active learning знижує частку\
    невдач і підвищує результати іспитів у STEM (Freeman et al., 2014)
  ])
]

== Вибір типу лекції під результат навчання

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let rows = (
        ([Знати\ означення], [Інформаційна], 3.3),
        ([Проаналізувати\ рішення], [Проблемна], 1.1),
        ([Зрозуміти\ структуру/схему], [Візуалізація], -1.1),
        ([Знайти помилку\ в розрахунку], [Із заплано-\ ваними помилками], -3.3),
      )
      for (left, right, y) in rows {
        rect((-6.2, y - 0.75), (-1.6, y + 0.75), fill: node-fill, stroke: node-stroke)
        content((-3.9, y), align(center, text(size: 11pt)[#left]))
        rect((1.6, y - 0.75), (6.2, y + 0.75), fill: rgb("#2f5fa8"), stroke: none)
        content((3.9, y), align(center, text(size: 11pt, fill: white)[#right]))
        line((-1.6, y), (1.6, y), mark: (end: ">"), stroke: 1.4pt + accent)
      }
    })
  ]
]

== Висновок

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      circle((0, 0), radius: 1.6, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), align(center, text(fill: white, size: 11pt, weight: "bold")[Дидактична\ мета заняття]))
      let labels = (
        [Вступна], [Інформа-#linebreak()ційна], [Оглядова], [Проблемна], [Візуалі-#linebreak()зація], [Вдвох], [Консуль-#linebreak()тація],
      )
      let n = labels.len()
      let r = 4.1
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        circle(p, radius: 1.15, fill: node-fill, stroke: node-stroke)
        content(p, align(center, text(size: 9.5pt)[#labels.at(i)]))
        let (s, e) = shrink((0, 0), p, 1.6, 1.15)
        line(s, e, stroke: 0.8pt + node-stroke)
      }
    })
    #v(0.4em)
    #text(size: 16pt, style: "italic")[
      Немає «найкращого» типу лекції — є доречний тип під мету заняття.\
      Курс не повинен складатися з лекцій лише одного типу.
    ]
  ]
]
