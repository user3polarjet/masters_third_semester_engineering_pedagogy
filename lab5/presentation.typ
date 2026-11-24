#import "@preview/touying:0.6.1": *
#import themes.university: *
#import "@preview/cetz:0.4.2"

#show: university-theme.with(
  aspect-ratio: "16-9",
  align: horizon,
  config-info(
    title: [Вимоги до структури і змісту програми навчальної дисципліни],
    author: [Панченко С. В., ІП-51мн],
    date: datetime(year: 2026, month: 11, day: 24),
  ),
)

#set text(font: "Liberation Sans", size: 22pt, lang: "uk", hyphenate: false)
#set par(justify: true)

// ---------- допоміжні стилі для cetz ----------
#let node-fill = rgb("#eef3fb")
#let node-stroke = rgb("#2f5fa8")
#let accent = rgb("#c0392b")
#let good = rgb("#2e7d4f")
#let good-fill = rgb("#e6f4ec")

// одиниця cetz = 1.3 см за замовчуванням; на слайдах із вільним місцем — більше
#let cv(body, length: 1.3cm) = cetz.canvas(length: length, body)

// підпис під діаграмою
#let cap(body, size: 16pt) = align(center, text(size: size, style: "italic", body))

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
== Вимоги до програми навчальної дисципліни

#slide[
  #align(center)[
    #v(1fr)
    #cv(length: 1.4cm, {
      import cetz.draw: *
      circle((0, 0), radius: 1.5, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), align(center, text(fill: white, weight: "bold", size: 14pt)[Програма\ дисципліни]))
      let outer = (
        ([Мета й#linebreak()результати], -3.8, 1.9),
        ([Структура#linebreak()й обсяг], 3.8, 1.9),
        ([Зміст і#linebreak()заняття], -3.8, -1.9),
        ([Контроль#linebreak()і ресурси], 3.8, -1.9),
      )
      for (label, x, y) in outer {
        circle((x, y), radius: 1.45, fill: node-fill, stroke: node-stroke)
        content((x, y), align(center, text(size: 13pt)[#label]))
        let (s, e) = shrink((0, 0), (x, y), 1.5, 1.45)
        line(s, e, stroke: 0.9pt + node-stroke)
      }
    })
    #v(0.5fr)
    #text(size: 20pt, style: "italic")[
      Програма — місток між освітньою програмою і кожним заняттям
    ]
    #v(1fr)
  ]
]

== Що таке програма навчальної дисципліни

#slide[
  #grid(columns: (1fr, 1fr), gutter: 2em)[
    - *Нормативний документ* курсу
    - Визначає мету, місце в підготовці фахівця, результати, зміст, обсяг і вид контролю
    - Основа для робочої програми й планування занять
  ][
    #cv(length: 1.5cm, {
      import cetz.draw: *
      let items = (
        ([Освітньо-професійна\ програма й стандарт], 2.7, false),
        ([Програма навчальної\ дисципліни], 0.9, true),
        ([Робоча програма\ кредитного модуля], -0.9, false),
        ([Навчальні заняття\ й контроль], -2.7, false),
      )
      for (label, y, hl) in items {
        rect((-2.9, y - 0.55), (2.9, y + 0.55), fill: if hl { rgb("#2f5fa8") } else { node-fill }, stroke: node-stroke)
        content((0, y), align(center, text(size: 12.5pt, fill: if hl { white } else { black }, weight: if hl { "bold" } else { "regular" })[#label]))
      }
      for y in (2.7, 0.9, -0.9) {
        line((0, y - 0.55), (0, y - 1.25), mark: (end: ">"), stroke: 1.5pt + accent)
      }
    })
  ]
]

== Види програм

#slide[
  #align(center)[
    #cv(length: 1.55cm, {
      import cetz.draw: *
      let cols = (
        ([Типова], [складова нормативної\ частини освітньо-\ професійної програми], -4.5),
        ([Варіативна], [за вибором закладу\ або студентів], 0),
        ([Робоча програма], [кредитного модуля:\ конкретний рік\ і форма навчання], 4.5),
      )
      for (head, ex, x) in cols {
        rect((x - 2.05, 0.5), (x + 2.05, 1.7), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 1.1), text(fill: white, size: 14pt, weight: "bold")[#head])
        rect((x - 2.05, -1.9), (x + 2.05, 0.5), fill: node-fill, stroke: node-stroke)
        content((x, -0.7), align(center, text(size: 12.5pt)[#ex]))
      }
    })
  ]
  #v(0.2em)
  #cap[
    Програму уніфікують для кількох спеціальностей;\
    особливості спеціальності й форми навчання — у робочій програмі
  ]
]

== Хто розробляє й затверджує

#slide[
  #align(center)[
    #cv(length: 1.55cm, {
      import cetz.draw: *
      let cols = (
        ([Кафедра], [розробляє;\ відповідальний —\ завідувач кафедри], -4.6),
        ([Методична комісія], [цілісність, зв’язки,\ без дублювання], 0),
        ([Декан (директор)], [затверджує\ як «замовник»], 4.6),
      )
      for (head, ex, x) in cols {
        rect((x - 1.95, 0.4), (x + 1.95, 1.6), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 1.0), text(fill: white, size: 13.5pt, weight: "bold")[#head])
        rect((x - 1.95, -1.6), (x + 1.95, 0.4), fill: node-fill, stroke: node-stroke)
        content((x, -0.6), align(center, text(size: 12.5pt)[#ex]))
      }
      for x in (-2.3, 2.3) {
        line((x - 0.3, 0.5), (x + 0.3, 0.5), mark: (end: ">"), stroke: 1.6pt + accent)
      }
      rect((-4.4, -3.4), (4.4, -2.2), fill: good-fill, stroke: good)
      content((0, -2.8), align(center, text(size: 13pt)[затвердити не пізніше ніж\ за 2 місяці до початку навчання]))
    })
  ]
  #v(0.2em)
  #cap(size: 15pt)[
    Загальні дисципліни магістерської підготовки: Методична рада університету → перший проректор
  ]
]

== Вимоги до розробки програми

#slide[
  #align(center)[
    #cv(length: 1.45cm, {
      import cetz.draw: *
      let rows = (
        ([Актуальність], [новітні досягнення\ науки й техніки], 2.9),
        ([Наступність], [що передує дисципліні\ і що вона забезпечує], 1.45),
        ([Міждисциплінарні\ зв’язки], [без дублювань\ і прогалин], 0),
        ([Професійна\ спрямованість], [зв’язок із діяльністю\ фахівця], -1.45),
        ([Мотивація], [інтерес до спеціальності,\ значущість праці], -2.9),
      )
      for (left, right, y) in rows {
        rect((-6.4, y - 0.62), (-1.7, y + 0.62), fill: node-fill, stroke: node-stroke)
        content((-4.05, y), align(center, text(size: 13pt, weight: "bold")[#left]))
        rect((1.7, y - 0.62), (6.4, y + 0.62), fill: rgb("#2f5fa8"), stroke: none)
        content((4.05, y), align(center, text(size: 12.5pt, fill: white)[#right]))
        line((-1.7, y), (1.7, y), mark: (end: ">"), stroke: 1.4pt + accent)
      }
    })
  ]
]

== Етапи розробки програми

#slide[
  #align(center)[
    #cv(length: 1.4cm, {
      import cetz.draw: *
      let steps = (
        [Призначення#linebreak()і мета],
        [Склад і#linebreak()структура],
        [Результати#linebreak()навчання],
        [Практичні й#linebreak()лабораторні],
        [Самостійна#linebreak()робота й#linebreak()завдання],
        [Контрольні#linebreak()заходи],
      )
      for (i, label) in steps.enumerate() {
        let x0 = -6.4 + i * 2.15
        let top = -0.2 + i * 0.7
        rect((x0, -3.0), (x0 + 2.05, top), fill: if i == 2 { rgb("#2f5fa8") } else { node-fill }, stroke: node-stroke)
        circle((x0 + 1.025, top - 0.5), radius: 0.3, fill: accent, stroke: none)
        content((x0 + 1.025, top - 0.5), text(size: 12pt, fill: white, weight: "bold")[#(i + 1)])
        content((x0 + 1.025, top - 1.55), align(center, text(size: 11.5pt, fill: if i == 2 { white } else { black }, weight: if i == 2 { "bold" } else { "regular" })[#label]))
      }
    })
  ]
  #v(0.2em)
  #cap[
    Результати навчання — опора для решти кроків: від них залежать заняття, СРС і контроль
  ]
]

== Структура програми дисципліни

#slide[
  #align(center)[
    #cv(length: 1.55cm, {
      import cetz.draw: *
      let cols = (
        ([Для чого?], [Вступ\ \ 1\. Мета й завдання], -4.875),
        ([Що і скільки?], [2\. Структура\ (кредити, години)\ \ 3\. Зміст], -1.625),
        ([Як навчаємо?], [4\. Практичні\ (семінарські)\ 5\. Лабораторні\ 6\. Індивідуальні\ завдання], 1.625),
        ([Ресурси], [7\. Література\ 8\. Засоби\ діагностики\ 9\. Методичні\ рекомендації], 4.875),
      )
      for (head, body, x) in cols {
        rect((x - 1.55, 1.3), (x + 1.55, 2.5), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 1.9), text(fill: white, size: 13.5pt, weight: "bold")[#head])
        rect((x - 1.55, -2.5), (x + 1.55, 1.3), fill: node-fill, stroke: node-stroke)
        content((x, -0.6), align(left, text(size: 12.5pt)[#body]))
      }
    })
  ]
  #v(0.2em)
  #cap(size: 15pt)[
    Форма № Н-3.03: перед розділами — титул із затвердженням, ухваленням і розробниками
  ]
]

== Вступ: місце дисципліни в підготовці

#slide[
  #align(center)[
    #cv(length: 1.5cm, {
      import cetz.draw: *
      let cols = (
        ([що передує], [психологічні\ дисципліни\ бакалаврату], -4.6, false),
        ([ця дисципліна], [Інженерна\ педагогіка], 0, true),
        ([що забезпечується], [дисципліни загальної\ і професійної\ підготовки], 4.6, false),
      )
      for (tag, body, x, hl) in cols {
        content((x, 2.5), text(size: 12.5pt, fill: accent, weight: "bold")[#tag])
        rect((x - 1.95, 0.0), (x + 1.95, 1.9), fill: if hl { rgb("#2f5fa8") } else { node-fill }, stroke: node-stroke)
        content((x, 0.95), align(center, text(size: 13pt, fill: if hl { white } else { black }, weight: if hl { "bold" } else { "regular" })[#body]))
      }
      for x in (-2.3, 2.3) {
        line((x - 0.3, 0.95), (x + 0.3, 0.95), mark: (end: ">"), stroke: 1.6pt + accent)
      }
      rect((-5.0, -2.9), (5.0, -1.4), fill: good-fill, stroke: good)
      content((0, -2.15), align(center, text(size: 13pt)[у вступі фіксують: освітньо-професійну програму,\ цикл підготовки, предмет вивчення]))
    })
  ]
  #v(0.2em)
  #cap(size: 15pt)[Приклад — силабус «Інженерної педагогіки» (КПІ, 2023–24)]
]

== Мета й завдання: здатності та результати

#slide[
  #align(center)[
    #cv(length: 1.4cm, {
      import cetz.draw: *
      // формула: діяльність + об’єкт = здатність
      let fx = (
        ([діяльність], -4.8, false),
        ([об’єкт діяльності], 0, false),
        ([здатність], 4.8, true),
      )
      for (label, x, hl) in fx {
        rect((x - 1.8, 2.2), (x + 1.8, 3.4), fill: if hl { rgb("#2f5fa8") } else { node-fill }, stroke: node-stroke)
        content((x, 2.8), text(size: 13.5pt, fill: if hl { white } else { black }, weight: "bold")[#label])
      }
      content((-2.4, 2.8), text(size: 16pt, weight: "bold", fill: accent)[+])
      content((2.4, 2.8), text(size: 16pt, weight: "bold", fill: accent)[=])
      content((0, 1.5), align(center, text(size: 12.5pt, style: "italic")[«здатність використовувати методи математичного аналізу в інженерних розрахунках»]))
      // знання, уміння, досвід
      let res = (([Знання], -4.8), ([Уміння], 0), ([Досвід], 4.8))
      for (label, x) in res {
        rect((x - 1.8, -0.7), (x + 1.8, 0.5), fill: rgb("#2f5fa8"), stroke: none)
        content((x, -0.1), text(fill: white, size: 13.5pt, weight: "bold")[#label])
        line((x, -0.7), (x, -1.4), stroke: 1.4pt + accent)
      }
      line((-4.8, -1.4), (4.8, -1.4), stroke: 1.4pt + accent)
      line((0, -1.4), (0, -1.9), mark: (end: ">"), stroke: 1.4pt + accent)
      rect((-4.6, -3.3), (4.6, -1.9), fill: good-fill, stroke: good)
      content((0, -2.6), align(center, text(size: 13pt)[із рівнем сформованості —\ щоб результат можна було перевірити]))
    })
  ]
]

== Структура дисципліни й обсяг

#slide[
  #align(center)[
    #cv(length: 1.5cm, {
      import cetz.draw: *
      content((0, 2.4), text(size: 14pt, weight: "bold")[«Інженерна педагогіка»: 2 кредити ECTS = 60 годин])
      // 60 год на 12 одиниць: 0,2 одиниці на годину
      let parts = (
        ([Лекції\ 18 год], 18, rgb("#2f5fa8"), white),
        ([Практичні\ 18 год], 18, rgb("#5b86c4"), white),
        ([СРС\ 24 год], 24, node-fill, black),
      )
      let x = -6.0
      for (label, h, fill, ink) in parts {
        let w = h * 0.2
        rect((x, 0.2), (x + w, 1.8), fill: fill, stroke: node-stroke)
        content((x + w / 2, 1.0), align(center, text(size: 13pt, fill: ink, weight: "bold")[#label]))
        x += w
      }
      content((0, -0.5), text(size: 12.5pt)[9 тем × (2 год лекція + 2 год практичне + 2–4 год СРС)])
      rect((-5.0, -2.6), (5.0, -1.2), fill: good-fill, stroke: good)
      content((0, -1.9), align(center, text(size: 13pt)[вид контролю: залік і модульна контрольна робота]))
    })
  ]
  #v(0.2em)
  #cap(size: 15pt)[
    У програмі також: перелік кредитних модулів і розподіл годин для кожної форми навчання
  ]
]

== Узгодженість: результат → заняття → контроль

#slide[
  #align(center)[
    #cv(length: 1.45cm, {
      import cetz.draw: *
      let xs = (-4.7, 0, 4.7)
      let heads = ([Результат навчання], [Заняття й СРС], [Засіб діагностики])
      for (i, x) in xs.enumerate() {
        rect((x - 2.0, 2.2), (x + 2.0, 3.3), fill: rgb("#2f5fa8"), stroke: none)
        content((x, 2.75), text(fill: white, size: 13pt, weight: "bold")[#heads.at(i)])
      }
      let rows = (
        ([розробляти засоби\ діагностики результатів\ навчання], [Тема 7: вимоги до\ контрольних завдань], [залікова контрольна\ робота (тести)], 0.7),
        ([знати вимоги до складу\ навчально-методичної\ документації], [Практичне заняття 6:\ вимоги до програми], [питання заліку про\ методичне забезпечення], -1.9),
      )
      for (a, b, c, y) in rows {
        for (j, (x, txt)) in ((xs.at(0), a), (xs.at(1), b), (xs.at(2), c)).enumerate() {
          rect((x - 2.0, y - 1.0), (x + 2.0, y + 1.0), fill: node-fill, stroke: node-stroke)
          content((x, y), align(center, text(size: 11.5pt)[#txt]))
        }
        for x in (-2.35, 2.35) {
          line((x - 0.3, y), (x + 0.3, y), mark: (end: ">"), stroke: 1.5pt + accent)
        }
      }
    })
  ]
  #v(0.2em)
  #cap(size: 15pt)[
    Результат формулюють так, щоб його можна було перевірити
  ]
]

== Висновок

#slide[
  #align(center)[
    #cv(length: 1.05cm, {
      import cetz.draw: *
      circle((0, 0), radius: 1.7, fill: rgb("#2f5fa8"), stroke: none)
      content((0, 0), align(center, text(fill: white, size: 11pt, weight: "bold")[Узгоджена\ програма\ дисципліни]))
      let labels = (
        [Мета], [Результати], [Структура], [Зміст], [Заняття], [Контроль], [Ресурси],
      )
      let n = labels.len()
      let r = 3.9
      for i in range(n) {
        let ang = 90deg - i * 360deg / n
        let p = (r * calc.cos(ang), r * calc.sin(ang))
        circle(p, radius: 1.2, fill: node-fill, stroke: node-stroke)
        content(p, align(center, text(size: 10pt)[#labels.at(i)]))
        let (s, e) = shrink((0, 0), p, 1.7, 1.2)
        line(s, e, stroke: 0.8pt + node-stroke)
      }
    })
    #v(0.4em)
    #text(size: 16pt, style: "italic")[
      Програма — не формальність, а проєкт курсу: від компетентності до перевірки.\
      Робоча програма лише деталізує його для конкретного року й форми навчання.
    ]
  ]
]
