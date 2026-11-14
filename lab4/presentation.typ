#import "@preview/touying:0.6.1": *
#import themes.university: *
#import "@preview/cetz:0.4.2"

#show: university-theme.with(
  aspect-ratio: "16-9",
  align: horizon,
  config-info(
    title: [Методи розв’язання педагогічних конфліктів],
    author: [Панченко С. В., ІП-51мн],
    date: datetime(year: 2026, month: 11, day: 14),
  ),
)

#set text(font: "Liberation Sans", size: 22pt, lang: "uk")
#set par(justify: true)

// ---------- допоміжні стилі для cetz ----------
#let node-fill = rgb("#eef3fb")
#let node-stroke = rgb("#2f5fa8")
#let accent = rgb("#c0392b")
#let good = rgb("#2e7d4f")
#let good-fill = rgb("#e6f4ec")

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
== Методи розв’язання педагогічних конфліктів

#slide[
  #align(center)[
    #v(1fr)
    #cetz.canvas({
      import cetz.draw: *
      circle((0, 0), radius: 1.5, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), text(fill: white, weight: "bold", size: 13pt)[Конфлікт])
      let outer = (
        ([Профі-#linebreak()лактика], -3.8, 1.9),
        ([Діалог], 3.8, 1.9),
        ([Посеред-#linebreak()ництво], -3.8, -1.9),
        ([Процедура], 3.8, -1.9),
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
      Конфлікт — не поразка педагога, а ситуація, якою можна керувати
    ]
    #v(1fr)
  ]
]

== Що таке педагогічний конфлікт

#slide[
  #grid(columns: (1fr, 1.1fr), gutter: 2em)[
    - Зіткнення протилежних цілей, інтересів чи позицій учасників освітнього процесу
    - Ролі *нерівні*: викладач оцінює, студент залежить від оцінки
    - Сам по собі конфлікт — не патологія, а нормальний наслідок взаємодії
  ][
    #cetz.canvas({
      import cetz.draw: *
      let t = (0, 2.6)
      let l = (-3.3, -1.6)
      let r = (3.3, -1.6)
      circle(t, radius: 1.25, fill: rgb("#2f5fa8"), stroke: none)
      content(t, text(fill: white, size: 11pt, weight: "bold")[Викладач])
      circle(l, radius: 1.25, fill: node-fill, stroke: node-stroke)
      content(l, text(size: 11pt)[*Студенти*])
      circle(r, radius: 1.25, fill: node-fill, stroke: node-stroke)
      content(r, align(center, text(size: 10.5pt)[*Адміні-*\ *страція*]))
      for (a, b) in ((t, l), (t, r), (l, r)) {
        let (s, e) = shrink(a, b, 1.25, 1.25)
        line(s, e, mark: (end: ">", start: ">"), stroke: 1.5pt + accent)
      }
      content((-2.7, 0.9), text(size: 10pt, fill: accent)[оцінювання])
      content((2.9, 0.9), text(size: 10pt, fill: accent)[регламент])
      content((0, -2.4), text(size: 10pt, fill: accent)[права й вимоги])
    })
  ]
]

== Типи педагогічних конфліктів

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let cols = (
        ([Діяльності], [навчальні завдання,\ оцінка, терміни], -4.4),
        ([Поведінки], [порушення правил,\ дисципліни, етики], 0),
        ([Стосунків], [особиста неприязнь,\ конкуренція, образа], 4.4),
      )
      for (head, ex, x) in cols {
        rect((x - 1.95, 0.5), (x + 1.95, 1.7), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 1.1), text(fill: white, size: 13pt, weight: "bold")[#head])
        rect((x - 1.95, -1.7), (x + 1.95, 0.5), fill: node-fill, stroke: node-stroke)
        content((x, -0.6), align(center, text(size: 11pt)[#ex]))
      }
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    За змістом; за учасниками — «викладач–студент», «студент–студент», «викладач–адміністрація».\
    Тип конфлікту підказує, який метод доречний
  ])
]

== Конструктивний чи деструктивний?

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      circle((-5, 0), radius: 1.45, fill: rgb("#2f5fa8"), stroke: none)
      content((-5, 0), text(fill: white, size: 12pt, weight: "bold")[Конфлікт])
      rect((0.3, 1.2), (6.3, 2.9), fill: good-fill, stroke: good)
      content((3.3, 2.05), align(center, text(size: 11.5pt)[розв’язання проблеми,\ довіра, нові правила]))
      rect((0.3, -2.9), (6.3, -1.2), fill: rgb("#fbe9e7"), stroke: accent)
      content((3.3, -2.05), align(center, text(size: 11.5pt)[ескалація, особисті\ випади, втрата довіри]))
      let (s1, e1) = shrink((-5, 0), (0.3, 2.05), 1.45, 0)
      line(s1, e1, mark: (end: ">"), stroke: 2pt + good)
      let (s2, e2) = shrink((-5, 0), (0.3, -2.05), 1.45, 0)
      line(s2, e2, mark: (end: ">"), stroke: 2pt + accent)
      content((-1.9, 2.0), text(size: 11pt, fill: good, weight: "bold")[спільна проблема])
      content((-1.9, -2.0), text(size: 11pt, fill: accent, weight: "bold")[«ти проти мене»])
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    Результат залежить не від самого конфлікту, а від способу поведінки сторін (Deutsch, 1973)
  ])
]

== Стадії конфлікту й момент втручання

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // крива напруги
      let pts = ()
      for i in range(0, 61) {
        let x = -6 + i * 0.2
        let y = 0.15 + 3.0 * calc.exp(-calc.pow((x - 1.2) / 2.6, 2))
        pts.push((x, y))
      }
      line((-6.2, 0), (6.6, 0), mark: (end: ">"), stroke: 1.2pt + node-stroke)
      line((-6, -0.1), (-6, 3.8), mark: (end: ">"), stroke: 1.2pt + node-stroke)
      content((-6.1, 4.1), text(size: 11pt)[напруга])
      content((6.4, -0.45), text(size: 11pt)[час])
      line(..pts, stroke: 2.4pt + accent)
      // межі стадій
      for x in (-3.2, 0.0, 3.4) {
        line((x, -0.1), (x, 3.7), stroke: (paint: node-stroke, dash: "dashed", thickness: 0.8pt))
      }
      let zones = (
        ([Латентна], [профілактика], -4.6),
        ([Ескалація], [деескалація,\ діалог], -1.6),
        ([Пік], [третя сторона,\ процедура], 1.7),
        ([Спад], [домовленості,\ відновлення], 5.0),
      )
      for (head, how, x) in zones {
        content((x, -0.9), text(size: 11.5pt, weight: "bold")[#head])
        content((x, -1.8), align(center, text(size: 10pt, fill: node-stroke)[#how]))
      }
    })
  ]
  #v(0.2em)
  #align(center, text(size: 15pt, style: "italic")[
    Чим раніше втручання, тим дешевше — і тим простіші методи достатньо
  ])
]

== Стилі поведінки в конфлікті

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      line((-5.8, -3.4), (5.8, -3.4), mark: (end: ">"), stroke: 1.3pt + node-stroke)
      line((-5.8, -3.4), (-5.8, 3.6), mark: (end: ">"), stroke: 1.3pt + node-stroke)
      content((0, -3.95), text(size: 11.5pt)[кооперативність — увага до інтересів іншого])
      content((-6.4, 0.1), angle: 90deg, text(size: 11.5pt)[наполегливість — свої інтереси])
      let modes = (
        ([Суперництво], -3.6, 2.1, false),
        ([Співпраця], 3.6, 2.1, true),
        ([Компроміс], 0, 0, false),
        ([Уникнення], -3.6, -2.1, false),
        ([Пристосу-#linebreak()вання], 3.6, -2.1, false),
      )
      for (label, x, y, hl) in modes {
        circle((x, y), radius: 1.2, fill: if hl { rgb("#2f5fa8") } else { node-fill }, stroke: node-stroke)
        content((x, y), align(center, text(size: 10.5pt, fill: if hl { white } else { black }, weight: if hl { "bold" } else { "regular" })[#label]))
      }
    })
  ]
  #v(0.1em)
  #align(center, text(size: 15pt, style: "italic")[
    П’ять стилів (Thomas & Kilmann, 1974): «найкращого» немає — стиль обирають під ситуацію
  ])
]

== Профілактика: найкращий метод розв’язання

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let items = (
        ([Прозорі правила], [силабус, критерії\ оцінювання наперед], -5.0),
        ([Зворотний зв’язок], [регулярний, конкретний,\ без оцінки особистості], 0),
        ([Відкритий канал], [години консультацій,\ швидка відповідь], 5.0),
      )
      for (head, ex, x) in items {
        rect((x - 2.35, 0.4), (x + 2.35, 1.6), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 1.0), text(fill: white, size: 11.5pt, weight: "bold")[#head])
        rect((x - 2.35, -1.1), (x + 2.35, 0.4), fill: node-fill, stroke: node-stroke)
        content((x, -0.35), align(center, text(size: 10pt)[#ex]))
        line((x, -1.1), (x, -2.0), mark: (end: ">"), stroke: 1.4pt + accent)
      }
      line((-5.0, -2.0), (5.0, -2.0), stroke: 1.4pt + accent)
      rect((-4.2, -3.5), (4.2, -2.4), fill: good-fill, stroke: good)
      content((0, -2.95), text(size: 12pt)[конфлікт не виникає або помітний рано])
    })
  ]
]

== Принципові переговори: інтереси, а не позиції

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // айсберг: верх — позиція, низ — інтереси
      line((-2.0, 0), (0, 3.2), (2.0, 0), close: true, fill: node-fill, stroke: node-stroke)
      line((-2.0, 0), (-3.6, -2.0), (-1.4, -3.6), (1.6, -3.5), (3.5, -1.8), (2.0, 0), close: true, fill: rgb("#cfdcf0"), stroke: node-stroke)
      line((-6.2, 0), (6.2, 0), stroke: (paint: node-stroke, dash: "dashed", thickness: 1pt))
      content((0, 1.0), text(size: 11pt, weight: "bold")[Позиція])
      content((0, -0.7), text(size: 11pt, weight: "bold")[Інтереси])
      content((0, -1.5), text(size: 10pt)[стипендія])
      content((0, -2.1), text(size: 10pt)[страх відрахування])
      content((0, -2.7), text(size: 10pt)[відчуття справедливості])
      content((-5.7, 1.2), align(left, text(size: 10.5pt, fill: accent)[«Поставте\ мені залік»]))
    })
  ]
  #v(0.1em)
  #align(center, text(size: 15pt, style: "italic")[
    Позиції несумісні — інтереси часто сумісні (Fisher & Ury, 1981)
  ])
]

== Посередництво й залучення третьої сторони

#slide[
  #grid(columns: (1.1fr, 1fr), gutter: 1.5em)[
    #cetz.canvas({
      import cetz.draw: *
      let m = (0, 2.5)
      let a = (-3.0, -1.5)
      let b = (3.0, -1.5)
      circle(m, radius: 1.3, fill: rgb("#2f5fa8"), stroke: none)
      content(m, align(center, text(fill: white, size: 10.5pt, weight: "bold")[Посе-\ редник]))
      circle(a, radius: 1.2, fill: node-fill, stroke: node-stroke)
      content(a, text(size: 11pt)[Сторона А])
      circle(b, radius: 1.2, fill: node-fill, stroke: node-stroke)
      content(b, text(size: 11pt)[Сторона Б])
      let (s, e) = shrink(a, b, 1.2, 1.2)
      line(s, e, mark: (end: ">", start: ">"), stroke: 1.5pt + accent)
      for p in (a, b) {
        let (s1, e1) = shrink(m, p, 1.3, 1.2)
        line(s1, e1, stroke: 0.9pt + node-stroke)
      }
    })
  ][
    - *Медіація:* посередник веде розмову, *рішення — за сторонами*
    - *Арбітраж:* рішення виносить третя сторона
    - Хто: куратор, завкафедри, деканат, комісія з академічної доброчесності
  ]
]

== Алгоритм дій викладача

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let steps = (
        ([Зупинитися,\ знизити\ напругу], -4.6, 1.9),
        ([Вислухати\ до кінця], 0, 1.9),
        ([З’ясувати\ інтереси], 4.6, 1.9),
        ([Запропонувати\ варіанти], 4.6, -1.9),
        ([Домовитися\ про критерії], 0, -1.9),
        ([Зафіксувати\ й повернутися\ до роботи], -4.6, -1.9),
      )
      for (i, (label, x, y)) in steps.enumerate() {
        circle((x, y), radius: 1.45, fill: node-fill, stroke: node-stroke)
        content((x, y), align(center, text(size: 9.5pt)[#label]))
        circle((x - 1.15, y + 1.15), radius: 0.32, fill: accent, stroke: none)
        content((x - 1.15, y + 1.15), text(size: 11pt, fill: white, weight: "bold")[#(i + 1)])
      }
      for i in range(steps.len() - 1) {
        let p = (steps.at(i).at(1), steps.at(i).at(2))
        let q = (steps.at(i + 1).at(1), steps.at(i + 1).at(2))
        let (s, e) = shrink(p, q, 1.45, 1.45)
        line(s, e, mark: (end: ">"), stroke: 1.5pt + accent)
      }
    })
  ]
]

== Вибір методу під ситуацію

#slide[
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      let rows = (
        ([Спірна оцінка], [Розбір за критеріями,\ апеляційна процедура], 3.3),
        ([Порушення дисципліни\ на занятті], [Нагадати правила,\ розмова наодинці], 1.1),
        ([Конфлікт у команді\ проєкту], [Медіація викладача,\ розподіл ролей], -1.1),
        ([Особиста неприязнь\ між студентами], [Третя сторона,\ розведення сторін], -3.3),
      )
      for (left, right, y) in rows {
        rect((-6.4, y - 0.75), (-1.6, y + 0.75), fill: node-fill, stroke: node-stroke)
        content((-4.0, y), align(center, text(size: 11pt)[#left]))
        rect((1.6, y - 0.75), (6.4, y + 0.75), fill: rgb("#2f5fa8"), stroke: none)
        content((4.0, y), align(center, text(size: 10.5pt, fill: white)[#right]))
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
      circle((0, 0), radius: 1.7, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), align(center, text(fill: white, size: 10.5pt, weight: "bold")[Збереження\ стосунків і\ навчальної мети]))
      let labels = (
        [Профі-#linebreak()лактика], [Активне#linebreak()слухання], [Інтереси,#linebreak()не позиції], [Домов-#linebreak()леності], [Третя#linebreak()сторона], [Проце-#linebreak()дура], [Рефлексія],
      )
      let n = labels.len()
      let r = 4.1
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        circle(p, radius: 1.15, fill: node-fill, stroke: node-stroke)
        content(p, align(center, text(size: 9.5pt)[#labels.at(i)]))
        let (s, e) = shrink((0, 0), p, 1.7, 1.15)
        line(s, e, stroke: 0.8pt + node-stroke)
      }
    })
    #v(0.4em)
    #text(size: 16pt, style: "italic")[
      Єдиного «правильного» методу немає — є метод, доречний типу й стадії конфлікту.\
      Найкращий із них — той, що застосовано до того, як конфлікт виник.
    ]
  ]
]
