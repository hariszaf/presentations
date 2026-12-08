// Based on template from:
// https://github.com/JL-ghcoder/Typst-Pre-Template
#import "@preview/tiaoma:0.2.1"  // QR codes

// QR code with a handwritten caption, like friendly-polylux
#let qr(url, caption: none, size: 4cm) = align(center, stack(
  spacing: 0.4em,
  link(url, tiaoma.qrcode(url, options: (scale: 2.0), width: size)),
  if caption != none { text(font: "Excalifont", size: 0.7em, caption) },
))

#import "@preview/touying:0.4.2": *
#import "@preview/unify:0.6.0": num //标号
#import "@preview/academic-conf-pre:0.1.0" as theme-aus


#let s = theme-aus.register(aspect-ratio: "4-3") //4-3, 16-9

// Replace the theme's background logo (University of Sydney) on every slide.
// Use `none` for no logo, or e.g. place(bottom + right, dx: -1em, dy: -1em, image("figures/logo.jpg", width: 15%))
#let s = {
  s.methods.touying-new-section-slide = none  // no "Content" slide at each new section
  s.page-args.background = none  // logo now only on the final slide
  s = (s.methods.colors)(
    self: s,
    primary: rgb("#b98ad5"),       // title bar, highlights
    primary-dark: rgb("#6a3d8a"),  // box headers
    secondary: rgb("#e0c8f0"),
    tertiary: rgb("#8e5bb5"),
    neutral-darkest: rgb("#4c2d64"),  // header & footer bars (was black)
  )
  // bullets are built from the colour at register time, so rebuild them
  s.seu-knob-marker = box(width: 0.5em, place(dy: 0.1em, circle(
    radius: 0.25em,
    fill: gradient.radial(s.colors.primary.lighten(100%), s.colors.primary.darken(40%), focal-center: (30%, 30%)),
  )))
  s
}

#let s = (s.methods.info)(
  self: s,
  title: [
    Gossip in the Microbiome
  ],
  short-title: [Introduction \@ Uni Thessaly],
  subtitle: [
    Inferring microbial interactions and how they evolve
  ],
  author: [Haris Zafeiropoulos],
  date: [#datetime.today().display("[day] [month repr:long] [year]")],
  institution: [Balance of the Microverse \
    Friedrich Schiller University Jena],
)


// tblock
#let (init, slides, touying-outline, alert, speaker-note, tblock) = utils.methods(s)
#let (slide, empty-slide, title-slide, outline-slide, new-section-slide, ending-slide) = utils.slides(s)


#show: init
// make web/email links stand out (theme purple + underline);
// internal links, like the section navigation in the header, stay as they are
#show link: it => if type(it.dest) == str {
  underline(offset: 2pt, text(fill: rgb("#6a3d8a"), it))
} else { it }

#set text(font: "Andika")                               // all text
#show raw: set text(font: "Fantasque Sans Mono")        // code
#show math.equation: set text(font: "Lete Sans Math")   // maths
#show heading: set text(font: "Excalifont")             // slide titles (optional)
#set par(justify: false)  // no stretched word gaps in narrow boxes
#show: slides.with(title-slide: false)

#title-slide(
  authors: [Haris Zafeiropoulos \ \
 
  #set text(size: 0.9em)
  #link("mailto:haris.zafr@gmail.com")[haris.zafr\@gmail.com]
  \
  https://hariszaf.github.io

])

// Slide with Table of Contents (TOC)
// #outline-slide()


// small publication badge for tool titles: journal + year
// amber accent: use for the one key phrase of a slide
#let key(body) = text(fill: rgb("#d2700e"), weight: "bold", body)
#let pub(journal, year) = box(text(size: 0.6em, weight: "regular")[#h(0.3em)· _#(journal)_ #year])  // box: never splits across lines
// tool logo, centred at the top of a box body
#let tool-logo(path, height: 1.1cm) = align(center, image(path, height: height))

= Education
== Education and work experience
#grid(columns: (1fr, 1fr), gutter: 0.8em)[
  #set text(0.8em)
  #tblock(title: [Education & training])[
    - BSc — Biology, National \& Kapodestrian University of Athens, 2016
    - MSc — Bioinformatics, University of Crete, 2018
    - PhD — Developing approaches for the analysis of HTS, data integration \& metabolic networks, University of Crete, 2022
  ]
][
  #set text(0.8em)
  #tblock(title: [Post-doctoral studies])[
    - Lab of Microbial Systems Biology, KUL, 2022-2026
    - m3i lab, University of Jena, 2026 -
  ]
]

#tblock(title: [In one line])[
  Keen on *microbial interactions*, and building a *toolkit* to study those and their evolution.
]

= Microbial Ecology
== Developing solutions for the analysis of HTS data

#tblock(title: [Amplicon and Shotgun Metagenomics Analysis])[
  Support large scale (meta)analyses and metadata.
]

#grid(
  columns: (0.95fr, 0.95fr, 1.1fr),
  gutter: 0.6em,
    tblock(title: [#link("https://hariszaf.github.io/pema_documentation/")[#text(fill: white)[PEMA]] #pub("GigaScience", 2020)])[
    #set text(0.7em)
    #tool-logo("figures/pema_logo.png", height: 1.3cm)
    An end-to-end pipeline for *environmental DNA metabarcoding*, from raw reads to taxonomy-annotated ASVs/OTUs (12S, 16S, 18S, ITS, COI).
  ],
  tblock(title: [#link("https://github.com/hariszaf/DARN")[#text(fill: white)[DARN]] #pub("MBMG", 2021)])[
    #set text(0.7em)
    #tool-logo("figures/darn_logo.png", height: 1.3cm)
    A *Dark mAtteR iNvestigator* for COI amplicons: places reads on a reference tree to reveal how much of the signal is non-target or unknown taxa.
  ],
  tblock(title: [#link("https://metagoflow.readthedocs.io/en/latest/")[#text(fill: white)[metaGOflow]] #pub("GigaScience", 2023)])[
    #set text(0.7em)
    #tool-logo("figures/metaGOflow_logo.png", height: 1.3cm)
    A *metagenomics workflow* based on MGnify, for supporting marine Genomic Observatories, giving reproducible taxonomic and functional profiles packaged as RO-Crates.
  ],
)

#tblock(
  title: [
    #link("https://prego.hcmr.gr/")[#text(fill: white)[PREGO]] 
    #pub("Microorganisms", 2022)
  ])[
  #set text(0.7em)
  #box(baseline: 30%, image("figures/prego_logo.png", height: 0.9cm)) #h(0.5em)
  Extracting _Processes - Environments - Organisms_ associations, using text mining and data integrations on public literature and global repositories (MGnify, JGI/IMG etc.) 
]




// ---- microbetag 1: problem → idea (from HSCBB2026 slides 2 & 4) ----
== From a hairball to hypotheses
#let mtg-purple = rgb("#6a3d8a")
#let pattern(left, right) = grid(
  columns: (1fr, auto, 0.8fr),
  column-gutter: 0.4em,
  align: horizon,
  box(width: 100%, inset: 0.4em, radius: 5pt, fill: rgb("#f3eaf9"), { set par(justify: false); text(size: 13pt, hyphenate: false, left) }),
  text(size: 16pt, fill: mtg-purple)[→],
  box(width: 100%, inset: 0.4em, radius: 5pt, fill: rgb("#e0c8f0"), text(size: 13pt, weight: "bold", right)),
)

#v(1fr)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: horizon,
  stack(spacing: 0.5em,
    image("figures/hairball_squeezed.png", width: 100%),
    align(center, text(size: 12pt)[
      #set par(justify: false)
      Co-occurrence networks: thousands of *undirected* edges -- \
      _who_ works with _whom_, and _how_?
    ]),
  ),
  stack(spacing: 0.45em,
    text(size: 13pt, fill: luma(70))[Genomes can suggest *why* two taxa co-occur:],
    pattern([complementary pathways], [cross-feeding?]),
    pattern([overlapping needs], [competition?]),
    pattern([shared traits], [same niche?]),
  ),
)
#v(0.8em)
#align(center, stack(dir: ltr, spacing: 0.8em,
  box(baseline: 50%, image("figures/microbetag_logo.png", height: 2.6cm)),
  box(baseline: 50%, inset: 0.55em, radius: 6pt, fill: rgb("#e0c8f0"), text(size: 15pt)[
    turns the hairball into #key[testable hypotheses]
  ]),
))
#v(1.5fr)

// ---- microbetag 2: workflow + MGG (from HSCBB2026 slides 5 & 11) ----
== microbetag: how it works
#let flow(title, body, fill: rgb("#f3eaf9")) = box(
  width: 100%, inset: 0.35em, radius: 5pt, fill: fill, stroke: 0.8pt + mtg-purple,
  align(center)[
    #set par(justify: false)
    #text(size: 12pt, weight: "bold", fill: mtg-purple, title) \
    #text(size: 10pt, body)
  ],
)
#let flow-arrow = align(center + horizon, text(size: 16pt, fill: mtg-purple)[→])
#let mgg-panel(path, caption) = stack(spacing: 0.25em,
  image(path, height: 8cm),
  align(center, text(size: 12pt, caption)),
)

#grid(
  columns: (1fr, auto, 1fr, auto, 1.15fr, auto, 1fr),
  column-gutter: 0.2em,
  align: horizon,
  flow([Input], [abundance table \ _or_ network]),
  flow-arrow,
  flow([Genomes], [GTDB v207 (server) \ _or_ yours (Nextflow)]),
  flow-arrow,
  stack(spacing: 0.25em,
    flow([Nodes], [phenDB · FAPROTAX], fill: rgb("#e0c8f0")),
    flow([Edges], [pathway compl. · seeds], fill: rgb("#e0c8f0")),
  ),
  flow-arrow,
  flow([Cytoscape / MGG], [filter, cluster, \ enrichment]),
)
#v(0.6em)
#align(center, stack(dir: ltr, spacing: 0.6em,
  mgg-panel("figures/nodes-panels.png", [*Nodes:* taxonomy, traits]),
  mgg-panel("figures/edges-panelA.png", [*Edges:* donor → beneficiary]),
  mgg-panel("figures/edges-panelB.png", [*Edges:* KEGG modules, seed scores]),
))
#v(1fr)

== #link("https://microbetag.readthedocs.io/")[#text(fill: white)[microbetag]] #pub("Genome Biology", 2025)
  // one-line overview, then the two figures as large as the slide allows
  #align(center, text(size: 14pt)[
    Network #h(0.3em) → #h(0.3em)
    #box(inset: 0.25em, radius: 4pt, fill: rgb("#e0c8f0"))[*traits*]
    #box(inset: 0.25em, radius: 4pt, fill: rgb("#e0c8f0"))[*pathway complementarity*]
    #box(inset: 0.25em, radius: 4pt, fill: rgb("#e0c8f0"))[*seed scores \& complementarity*]
    #h(0.3em) → #h(0.3em) Cytoscape / MGG
  ])
  #v(0.1em)
  #align(center, image("figures/seed_compl.png", height: 7.2cm))
  #grid(
    columns: (1fr, auto),
    column-gutter: 0.8em,
    align: horizon,
    text(size: 13pt)[
      #set par(justify: false)
      *Seed complementarity:* a species' missing seed
      can be produced by a partner

      #v(0.4em)
      Precomputed for *GTDB v207*, or run locally (Nextflow)

      #v(0.4em)
      #text(size: 11pt, fill: luma(90))[_Genome Biology_ 26:292 (2025)]
    ],
    image("figures/seedComplPanel.png", height: 6.9cm),
  )
  #v(1fr)


= Metabolic modeling

// ---- intro 1: from genome to phenotype ----
== What is a genome-scale metabolic model?

#v(0.5em)
#align(center, text(size: 0.7em)[_"But how did you get the seed complementarities?"_])


#let gem-step(title, body, fill: rgb("#f3eaf9")) = box(
  width: 100%, height: 5cm, inset: 0.4em, radius: 6pt, fill: fill, stroke: 1pt + rgb("#6a3d8a"),
  align(center + horizon)[
    #set par(justify: false)
    #set text(hyphenate: false)
    #text(size: 15pt, weight: "bold", fill: rgb("#6a3d8a"), title) \
    #v(0.4em)
    #text(size: 12.5pt, body)
  ],
)
#let gem-arrow = align(center + horizon, text(size: 20pt, fill: rgb("#6a3d8a"))[→])

#v(1.4em)
#grid(
  columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1.1fr),
  column-gutter: 0.2em,
  row-gutter: 0.5em,
  align: horizon,
  gem-step([Genome], [annotated genes]),
  gem-arrow,
  gem-step([Reactions], [gene → enzyme → reaction \ (GPR rules)]),
  gem-arrow,
  gem-step([Network], [stoichiometric \ matrix *S* \ metabolites × reactions]),
  gem-arrow,
  gem-step([Constraints], [steady state \ *S·v = 0* \ flux bounds, medium]),
  gem-arrow,
  gem-step([Predictions], [growth, uptake & secretion, essential genes, #key[exchanges]], fill: rgb("#e0c8f0")),
  ..("annotation", "reconstruction", "", "", "simulation").map(l => (
    align(center, text(size: 12pt, fill: luma(110), style: "italic", l)), [])).flatten().slice(0, 9),
)

#v(0.8em)
#align(center, box(inset: 0.6em, radius: 6pt, fill: rgb("#e0c8f0"), text(size: 16pt)[
  A GEM is a #key[computable map] of everything an organism can do metabolically
]))
#v(0.6em)

#tblock(title: [Why metabolic models?])[
  #set text(0.7em)
  - Link genomes to *phenotypes*: what a microbe can take up, produce and exchange
  - Constraint-based methods (FBA, flux sampling) on genome-scale reconstructions
]
#v(1fr)

// ---- intro 2: constraint-based modelling ----
== Constraint-based modelling
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: horizon,
  // source: https://github.com/GeomScale/dingo (tutorials/figs/toy_model.png)
  image("figures/dingo_toy_model.png", width: 100%),
  text(size: 14pt)[
    #set par(justify: false)
    Unknown: the *flux* $v_i$ through every reaction

    #v(0.3em)
    - mass balance at steady state: $S dot v = 0$
    - capacity & medium: $alpha_i <= v_i <= beta_i$

    #v(0.3em)
    → a *polytope* of feasible flux states
  ],
)
#v(0.4em)
// source: https://github.com/GeomScale/dingo (tutorials/figs/fba.png), after Orth et al. 2010
#align(center, image("figures/dingo_fba.png", width: 80%))
#v(0.3em)
#align(center, box(inset: 0.5em, radius: 6pt, fill: rgb("#e0c8f0"), text(size: 14pt)[
  *FBA* picks *one* optimal point · *flux sampling* explores the *whole* space
]))
#v(1fr)

== GEMs reconstruction and analysis
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 0.6em,
  tblock(
    title:[
       #set text(size: 0.9em)
       #link("https://github.com/MGXlab/DNNGIOR")[#text(fill: white)[DNNGIOR]]
      #pub("iScience", 2024)
    ])[
    #set text(0.7em)
    Deep-learning–guided *gap-filling* of draft metabolic reconstructions.

    Now integrated with three GEM reconstruction (ModelSEEDPy, carve, gapseq) and MEMOTE 
    for semi-automated reconstructions. 
  ],
  tblock(
    title: [
      #set text(size: 0.8em)
      Inferring Interactions with FBA
      #pub( "BMC Bioinformatics", 2024)
    ])[
    #set text(0.7em)
    Prediction of growth rates with FBA using semi-curated GEMs is currently not sufficiently accurate to predict interaction strengths reliably.

  ],
  tblock(
    title: [
      #link("https://github.com/GeomScale/dingo")[#text(fill: white)[dingo]] 
      #pub("Bioinformatics Advances", 2024)
    ])[
    #set text(0.7em)
    #tool-logo("figures/dingo_logo.jpg", height: 1.4cm)
    Python package for *flux sampling* and analysis of metabolic networks.

    Able to sample the largest models available, with
    a variety of MCMC algorithms, and
    statistical guarantees.
    
    _Under development_: sampling community models
  ],
)

== dingo: beyond a single optimum
#let takeaway(body) = box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#e0c8f0"), {
  set par(justify: false)
  set text(size: 12pt, hyphenate: false)
  body
})

#align(center, text(size: 15pt)[
  FBA gives *one* optimal flux vector #h(0.4em) vs. #h(0.4em)
  flux sampling explores the *whole* feasible space
])
#v(0.5em)
#grid(
  columns: (0.9fr, 1.1fr),
  column-gutter: 0.8em,
  align: top,
  // left: marginal + GK1, stacked
  stack(spacing: 0.4em,
    // source: https://github.com/GeomScale/dingo (doc/e_coli_aconta.png)
    align(center, image("figures/dingo_aconta.png", height: 5.2cm)),
    takeaway[*Marginal:* the full *distribution* of a reaction's flux, also in *sub-optimal* growth],
    v(0.2em),
    // source: https://github.com/GeomScale/dingo (tutorials/figs/gk1.png)
    align(center, image("figures/dingo_gk1.png", height: 4.6cm)),
    takeaway[*GK1:* flux increases when the SARS-CoV-2 growth rate is maximised -- a potential *antiviral target*],
  ),
  // right: copula, large
  stack(spacing: 0.4em,
    v(1.8cm),
    image("figures/copula_o2_ethenol.svg", width: 100%),
    takeaway[*Copula:* O#sub[2] uptake and ethanol secretion are *negatively* coupled -- more respiration, less fermentation],
  ),
)
#v(1fr)

= Further modeling

== #link("https://mgrowthdb.gbiomed.kuleuven.be/")[#text(fill: white)[mgrowthdb]] #pub("under revision in Nat. Commun.", 2026) 
#align(center, image("figures/growthdb_logo.png", height: 1.3cm))
#grid(columns: (1fr, 1fr), gutter: 0.8em)[
  #set text(0.8em)
  - A database of *microbial growth* data (curves, conditions, metabolites)
  - Makes experimental data reusable for model building and validation
  - Bridges static metabolic models and *dynamics* over time
][
  // TODO: add a screenshot or growth-curve figure
  #align(center + horizon)[
    #image("figures/mgrowth_chart.svg", width: 100%)
    #image("figures/mgrowthdv-apps.png", width: 100%)
  ]
]

= Motivation

== Research Interests

#tblock(title: [Theoretical Framework for Microbial Interactions])[
  The architecture of metabolic networks as a proxy for
  the evolution of microbial features and their interactions
]
#image("figures/hypotheses_pyramids.png", width: 80%)

#grid(columns: (1.5fr, 1fr), column-gutter: 1em, [
  #set text(0.8em)
  Combining topological approaches (like Minimal Pathways) with 
  constraint-based modeling approaches (sampling)
  to study metabolic interactions space and probabilities
  and their corresponding genomes constraints 
  ], [
    #image("figures/exchanges-prob.png", width: 75%)
  ]
)


// ---- ideas to discuss (placeholders in [ ] to fill in) ----
== Ideas to discuss
#let idea(title, body, fill: rgb("#f3eaf9")) = box(
  width: 100%, height: 5.2cm, inset: 0.55em, radius: 6pt, fill: fill, stroke: 0.8pt + rgb("#6a3d8a"),
  [#text(size: 14pt, weight: "bold", fill: rgb("#6a3d8a"), title) #v(0.2em) #text(size: 12.5pt, body)],
)
#v(0.4em)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.8em,
  row-gutter: 0.8em,
  idea([What I bring], [
    - amplicon & metagenomics workflows (`PEMA`, `metaGOflow`)
    - co-occurrence network annotation (`prego`, `microbetag`)
    - metabolic modelling (`DNNGIOR`, `dingo`)
    - growth data (for modeling parameters tuning and validation) (`mgrowthdb`)
  ]),
  idea([Where I'm heading], [
    How the *architecture of metabolic networks* shapes microbial interactions -- and how they *evolve*
  ]),
  idea([Possible bridges with your lab], [
    I'd love to learn more about what you are currently working on, and how my so-far or futuretoolkit could be of use.
  ]),
  idea([Open question], align(center + horizon, text(size: 20pt, weight: "bold", fill: rgb("#d2700e"))[What would you need most?]),
    fill: rgb("#e0c8f0")),
)
#v(1fr)

// ---- final slide: thanks + QR codes + contact ----
#ending-slide(title: [Thanks for listening!])[
  I am happy to take your questions!
  #v(0.8em)
  #grid(
    columns: (auto, auto, auto),
    column-gutter: 2em,
    align: horizon,
    qr("https://hariszaf.github.io/", caption: [my website], size: 3.2cm),
    qr("https://github.com/hariszaf/presentations/tree/my-trajectory/MYWORK/main.pdf", caption: [Get these slides], size: 3.2cm),
    align(left, text(size: 14pt)[
      #link("mailto:haris.zafr@gmail.com")[haris.zafr\@gmail.com] \
      #link("https://hariszaf.github.io")[hariszaf.github.io]
    ]),
  )
  #place(bottom + right, dx: 1em, dy: 1em, image("figures/logo2_faded.png", width: 16%))
]
