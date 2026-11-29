#set page(
  width: 500pt,
  height: 210pt,
  margin: (x: 12pt, y: 9pt),
  fill: rgb("#ffffff"),
)

#set text(font: "Helvetica Neue", fill: rgb("#0f172a"), size: 7.5pt)
#set par(spacing: 0pt, leading: 0.44em)

#let col-kroki = (accent: rgb("#0284c7"), bg: rgb("#f0f9ff"), stroke: rgb("#38bdf8"), pill: rgb("#e0f2fe"))
#let col-ai    = (accent: rgb("#c01b67"), bg: rgb("#fdf2f8"), stroke: rgb("#ec4899"), pill: rgb("#fce7f3"))
#let col-back  = (accent: rgb("#d97706"), bg: rgb("#fffbeb"), stroke: rgb("#f59e0b"), pill: rgb("#fef3c7"))

#let zone-badge(label, theme) = box(
  fill: theme.pill,
  stroke: 0.7pt + theme.stroke,
  radius: 3.5pt,
  inset: (x: 5.5pt, y: 2.2pt),
)[
  #text(size: 6.1pt, weight: "bold", fill: theme.accent, tracking: 0.45pt)[#label]
]

#let ai-pill() = box(
  fill: rgb("#fce7f3"),
  stroke: 0.6pt + rgb("#f472b6"),
  radius: 3pt,
  inset: (x: 3.5pt, y: 1.3pt),
)[
  #text(size: 5.6pt, weight: "bold", fill: rgb("#be185d"), tracking: 0.3pt)[AI]
]

#let num-badge(n, accent) = box(
  width: 14pt,
  height: 14pt,
  fill: accent,
  radius: 3.5pt,
)[
  #align(center + horizon)[
    #text(size: 7.4pt, weight: "bold", fill: rgb("#ffffff"))[#n]
  ]
]

#let tool-card(num, name, role, detail, accent, has-ai: false, h: 60pt) = block(
  width: 100%,
  height: h,
  fill: rgb("#ffffff"),
  stroke: (top: 2.4pt + accent, rest: 0.65pt + rgb("#cbd5e1")),
  radius: 5pt,
  inset: (x: 7pt, y: 6pt),
)[
  #align(left + horizon)[
    #grid(
      columns: (auto, 1fr, auto),
      column-gutter: 4.5pt,
      align: horizon,
      num-badge(num, accent),
      text(size: 8.6pt, weight: "bold", fill: rgb("#0f172a"))[#name],
      if has-ai { ai-pill() } else { none },
    )
    #v(4.5pt)
    #text(size: 7.1pt, weight: "semibold", fill: accent)[#role]
    #v(2.5pt)
    #text(size: 6.4pt, fill: rgb("#475569"))[#detail]
  ]
]

#stack(
  dir: ttb,
  spacing: 4.5pt,

  // TOP ZONE: INSIDE KROKI (1 -> 2 -> 3 -> 4)
  block(
    width: 100%,
    height: 88pt,
    fill: col-kroki.bg,
    stroke: (paint: col-kroki.stroke, thickness: 1pt, dash: "dashed"),
    radius: 6pt,
    inset: (x: 8pt, y: 6pt),
  )[
    #grid(
      columns: (auto, 1fr, auto),
      align: horizon,
      zone-badge("INSIDE KROKI · LOCAL DOCKER OR CI", col-kroki),
      [],
      text(size: 6.2pt, fill: rgb("#64748b"), weight: "medium")[Core syntax → AI-expanded formats],
    )
    #v(5pt)
    #grid(
      columns: (1fr, 10pt, 1fr, 10pt, 1fr, 10pt, 1.08fr),
      align: horizon,
      tool-card("1", "Mermaid", "Fast default", "Flowcharts, sequence, Gantt & Git graphs", rgb("#0284c7")),
      align(center)[#text(size: 10.5pt, weight: "bold", fill: rgb("#94a3b8"))[→]],
      tool-card("2", "PlantUML", "Rich UML + skin", "C4, components with shared plantuml.cfg", rgb("#0369a1")),
      align(center)[#text(size: 10.5pt, weight: "bold", fill: rgb("#94a3b8"))[→]],
      tool-card("3", "Vega", "Charts & posters", "Data visuals & fixed-coordinate posters", rgb("#c01b67"), has-ai: true),
      align(center)[#text(size: 10.5pt, weight: "bold", fill: rgb("#94a3b8"))[→]],
      tool-card("4", "Graphviz HTML", "Cards & ports", "Nested <TABLE> UIs & exact cell edges", rgb("#9d174d"), has-ai: true),
    )
  ],

  // MIDDLE DIVIDER
  grid(
    columns: (1fr, auto, 1fr),
    column-gutter: 6pt,
    align: horizon,
    line(length: 100%, stroke: (paint: rgb("#cbd5e1"), thickness: 0.9pt, dash: "dashed")),
    box(
      fill: rgb("#f1f5f9"),
      stroke: 0.7pt + rgb("#cbd5e1"),
      radius: 8pt,
      inset: (x: 8pt, y: 2pt),
    )[
      #text(size: 5.8pt, weight: "bold", fill: rgb("#475569"), tracking: 0.55pt)[
        ▼  PLAIN TEXT IN GIT  ·  ESCALATE ONLY WHEN THE VISUAL DEMANDS IT  ▼
      ]
    ],
    line(length: 100%, stroke: (paint: rgb("#cbd5e1"), thickness: 0.9pt, dash: "dashed")),
  ),

  // BOTTOM ROW: OUTSIDE KROKI (left) + UNIVERSAL BACKUP EXCALIDRAW (right)
  grid(
    columns: (1.36fr, 12pt, 1fr),
    align: horizon,

    // Outside Kroki (5 -> 6)
    block(
      width: 100%,
      height: 82pt,
      fill: col-ai.bg,
      stroke: (paint: col-ai.stroke, thickness: 1pt, dash: "dashed"),
      radius: 6pt,
      inset: (x: 8pt, y: 6pt),
    )[
      #zone-badge("OUTSIDE KROKI · AI-AUTHORED", col-ai)
      #v(5pt)
      #grid(
        columns: (1fr, 10pt, 1fr),
        align: horizon,
        tool-card("5", "Typst", "Grids & typography", "Matrices, colspan & gradients", rgb("#c01b67"), has-ai: true, h: 54pt),
        align(center)[#text(size: 10.5pt, weight: "bold", fill: rgb("#94a3b8"))[→]],
        tool-card("6", "Direct SVG", "Exact geometry", "Radial layouts & pure vectors", rgb("#9d174d"), has-ai: true, h: 54pt),
      )
    ],

    // Dashed arrow to backup
    align(center + horizon)[
      #text(size: 10.5pt, weight: "bold", fill: rgb("#d97706"))[⇢]
    ],

    // Universal Backup: Excalidraw
    block(
      width: 100%,
      height: 82pt,
      fill: col-back.bg,
      stroke: (paint: col-back.stroke, thickness: 1pt, dash: "dashed"),
      radius: 6pt,
      inset: (x: 8pt, y: 6pt),
    )[
      #zone-badge("UNIVERSAL BACKUP · MANUAL LAYOUT?", col-back)
      #v(5pt)
      #block(
        width: 100%,
        height: 54pt,
        fill: rgb("#ffffff"),
        stroke: (left: 2.6pt + rgb("#d97706"), rest: 0.65pt + rgb("#fcd34d")),
        radius: 5pt,
        inset: (x: 8pt, y: 6pt),
      )[
        #align(left + horizon)[
          #grid(
            columns: (auto, 1fr),
            column-gutter: 5pt,
            align: horizon,
            box(width: 14pt, height: 14pt, fill: rgb("#d97706"), radius: 3.5pt)[
              #align(center + horizon)[
                #text(font: "Arial Unicode MS", size: 8.5pt, fill: rgb("#ffffff"))[★]
              ]
            ],
            text(size: 9pt, weight: "bold", fill: rgb("#0f172a"))[Excalidraw],
          )
          #v(4pt)
          #text(size: 7.1pt, weight: "semibold", fill: rgb("#b45309"))[Offline IDE plugin · Git JSON · Kroki]
          #v(2.5pt)
          #text(size: 6.4pt, fill: rgb("#475569"))[Freehand sketches & manual tweaks for any layer]
        ]
      ]
    ],
  ),
)
