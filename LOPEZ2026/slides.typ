#import "@preview/polylux:0.4.0": *
#import "@preview/friendly-polylux:0.1.0" as friendly
#import friendly: titled-block
#import "@preview/tiaoma:0.2.1"  // QR codes

#show: friendly.setup.with(
  short-title: [m3i methodological seminars - 2026.12.02 ],
  short-speaker: [Zafeiropoulos],
)

#set text(size: 30pt, font: "Andika")
#show raw: set text(font: "Fantasque Sans Mono")
#show math.equation: set text(font: "Lete Sans Math")
// make web/email links stand out; internal links stay as they are
#show link: it => if type(it.dest) == str {
  // the title-slide website link is drawn smaller
  let size = if it.dest == "https://hariszaf.github.io" { 0.7em } else { 1em }
  underline(offset: 2pt, text(size: size, fill: rgb("#e7a90d"), it))
} else { it }


// ----------------
// Fot status table
#let accent = rgb("#3b5b92")

#let chip(label, color) = box(
  inset: (x: 0.5em, y: 0.25em),
  radius: 4pt,
  fill: color.lighten(82%),
  stroke: 0.8pt + color,
  text(size: 0.85em, weight: "bold", fill: color.darken(12%), label),
)

#let st-release   = chip([new release], rgb("#2e7d32"))
#let st-published = chip([published],   rgb("#2e7d32"))
#let st-accepted  = chip([accepted],   rgb("#2e7d32"))
#let st-review    = chip([in review],   accent)
#let st-revision  = chip([under revision],   rgb("#3b928e")
)
#let st-running   = chip([running],     rgb("#c08a00"))
#let st-rejected   = chip([rejected],     rgb("#c62828"))
#let st-planned   = chip([planned],     luma(120))

#let project(name, desc) = [
  #text(weight: "bold", name) \
  #text(size: 0.78em, fill: luma(110), desc)
]
// ----------------



#friendly.title-slide(
  title: [
    I. Updates on running projects (cont'd)\
    II. JC (Part II: _the model_)
  ],
  speaker: [
    #pad(top: -0.7cm)[
      // Haris Zafeiropoulos
      #v(-0.6em)
      #block(below: 0.3em, text(size: 0.4em)[
        #set par(leading: 0.35em, spacing: 0.6em)
        // Post-doctoral researcher \ 
        // Mechanisms of Microbial Metabolic Interactions (m3i) 

        Friedrich Schiller University Jena \
        Cluster of Excellence Balance of the Microverse \
        // Institute of Biodiversity, Ecology and Evolution
      ])
    ]
    #v(-1.4em)  // pulls the website line up under the affiliation
  ],
  conference: [
     m3i methodological seminars
  ],
  speaker-website: "hariszaf.github.io", // theme adds https:// itself; use `none` to disable
  slides-url: "https://github.com/hariszaf/presentations/tree/main/OXYFLEX-1",
  qr-caption: text(font: "Excalifont")[Get these slides],
  logo: image("figs/avatar.png", height: 5em),
)

// --- helpers for the stub phase -------------------------------------
// A grey box standing in for a figure you haven't made/exported yet.
#let todo-fig(caption, height: 6cm) = align(center, block(
  width: 90%, height: height, radius: 8pt,
  fill: luma(245), stroke: (paint: luma(180), thickness: 1pt, dash: "dashed"),
  align(center + horizon, text(size: 0.5em, fill: luma(110), caption)),
))

// A divider between the two project blocks.
#let divider(name, subtitle) = slide[
  #align(center + horizon)[
    #text(size: 1.4em, weight: "bold", name)
    #v(-0.4em)
    #text(size: 0.6em, fill: luma(110), subtitle)
  ]
]

// Placeholder prose, so empty slides are obvious in the PDF.
#let todo(body) = text(fill: rgb("#c62828"), [*TODO:* #body])


// --- 1. Orientation --------------------------------------------------
// One line per project + what you want from the room. No bullet outline.
#slide[
  = Today's main focus lies on..
  #set text(0.6em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [Going through the model of Lopez et al. 2026])[
      In last week's journal club we went through the paper, and now we want to go through the code and understand how it implements the model.
      Today, we will focus on the *model itself*, and then we will discuss the *simulation engine* and the *analysis layer*.
      #v(0.3em)
      #text(size: 0.8em, fill: luma(110))[
        interprations · assumptions · limitations
      ]
    ],
    titled-block(title: [Metabolic Interactions indices])[
      Based on our so-far journal clubs and study, let's have a quick 
      *overview* of what we have seen so-far, 
      and then have a *collective brainstorming* on what we can do next, and how-who!
      #v(0.3em)
      #text(size: 0.8em, fill: luma(110))[
        benchmarking · _when_ and _how-to_ use
        ]
    ],
  )
  #v(0.5em)
  #titled-block(title:[Philosophy of Biology])[
  A *suggestion* for a *book club* aiming at bringing together the two things I enjoy studying the most -- besides history #emoji.face.smile.sweat .]
]




// =====================================================================
//  PART I -- THE LOPEZ et al. (2026) MODEL
// =====================================================================
#divider(
  [Lopez et al. (2026) -- the model],
  [
    An evolving consumer--resource community in which a species \
    _is_ the set of metabolic pathways it has paid for
  ]
)



#slide[
  = What the study is actually for

  #set text(0.42em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.8em,
    titled-block(title: [The problem])[
      *Dysbiosis has no agreed definition.* Previous work tested single species or
      functions; the field's default current marker is *reduced diversity*.
      #v(0.25em)
      Re-examined across diseases, those signatures *vary by condition and by
      cohort* --- and none of them says anything about the ecology underneath.
    ],
    titled-block(title: [The gap])[
      Health and dysbiosis had already been proposed as *alternative stable
      states*, but with #text(fill: rgb("#c62828"))[no mechanistic
      justification].
      #v(0.25em)
      Hence the study came up with a *metabolically explicit model*, in which interactions are not assumed, but *emerge* from competition for shared resources and from
      cross-feeding.
    ],
    titled-block(title: [What came out])[
      *Two persistent states appear on their own*, matching real microbiomes in
      $alpha$- and $beta$-diversity, dominance, number of functions and
      excreted metabolites.
      #v(0.25em)
      Of the candidate readouts --- diversity, richness, number of substances
      --- the one that separates them cleanly is the *balance of interactions*.
      The labels then follow from it: $rho < 0$ healthy, $rho > 0$ dysbiotic.
      #v(0.25em)
      And *out of that, a metric* --- the ENBI.
    ],
  )
  #v(0.4em)
  #box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
    *The model identified the balance of interactions, $rho$, as what separates
    the two states it produces* --- which is what licenses calling them healthy
    and dysbiotic. ENBI is that idea made measurable where only abundances
    exist, so *the biomarker follows from the model, not the other way round.*
  ]
]


#slide[
  = Cross-feeding, competition, $rho$ #h(0.4em) #text(size: 0.4em, fill: luma(130))[(S8--S10)]

  #set text(0.40em)
  #box(width: 100%, inset: 0.45em, radius: 6pt, fill: rgb("#f5e6b8"))[
    In this model an interaction is a *flux*: what is actually being eaten, by
    whom, in an environment the community itself produced out of a single
    input. Hold that against the indices we come to later, which build the
    relation out of two genomes in a medium somebody chose.
  ]
  #v(0.35em)
  Cross-feeding from $i$ to $j$ --- $i$ eats $alpha$ and secretes $beta$, which $j$ then eats:
  $ c^+_(i j) = sum_(alpha beta delta) P^i_(alpha beta) P^j_(beta delta) r_i (S_alpha) r_j (S_beta) B_i B_j $
  Competition --- $i$ and $j$ reach for the same $alpha$:
  $ c^-_(i j) = sum_(alpha beta delta) P^i_(alpha beta) P^j_(alpha delta) r_i (S_alpha) r_j (S_alpha) B_i B_j $
  #v(0.15em)
  #text(size: 0.95em, fill: luma(95))[
    Each is a sum of products of two organisms' own terms, $B_i P^i r_i$ against
    $B_j P^j r_j$. The *only* difference is the index they are joined on: $beta$
    for S8, what $i$ makes and $j$ eats; $alpha$ for S9, what both eat.
  ]
  #v(0.2em)
  $c^+$ is positive and *non-symmetric*; $c^-$ is positive and *symmetric*. The
  net interaction is their imbalance, over distinct pairs only:
  $ rho = (sum_(i eq.not j) (c^+_(i j) - c^-_(i j))) / (sum_(i eq.not j) (c^+_(i j) + c^-_(i j))) $
  #v(0.2em)
  #text(fill: rgb("#3b5b92"))[
    They $rho < 0$ *defines* the healthy state and $rho > 0$ the dysbiotic one ---
    as they say _"the definition most in agreement with the classification of states obtained through visual inspection."_.
  ]
]

#slide[
  = Two $rho$'s, and what they are for

  #set text(0.42em)
  #let node(body, fill: luma(250), line: luma(170)) = box(
    width: 100%, inset: (x: 0.4em, y: 0.42em), radius: 5pt, fill: fill,
    stroke: 0.7pt + line, align(center, body),
  )
  #let ar = align(center, text(fill: luma(130), size: 1.15em)[$arrow.r$])
  #let lab(body) = text(fill: accent, size: 0.92em)[#body]

  #grid(
    columns: (6.6em, 1.15fr, 1.1em, 1.25fr, 1.1em, 1fr, 1.1em, 0.78fr),
    rows: (auto, 1.1em, auto, auto, auto),
    align: horizon,
    row-gutter: 0.35em,

    lab[*in the model, \ exactly*],
    node[simulation state \ $B_i$, $S_alpha$, $P^i$], ar,
    grid.cell(colspan: 3, node[
      $c^+_(i j)$, $c^-_(i j)$ #h(0.5em) S8--S9 \
      #text(size: 0.85em, fill: luma(115))[summed straight from the state --- nothing is fitted]
    ]), ar,
    node(fill: rgb("#e8f0e4"), line: rgb("#2e7d32"))[$bold(rho)$ \ S10],

    [], align(center, text(fill: luma(130), size: 1.15em)[$arrow.b$]),
    [], [], [], [], [], [],

    lab[*the same run, \ through the pipeline*],
    node[sampled abundances \ (just a count table)], ar,
    node[FlashWeave · BEEM \ LIMITS], ar,
    node[$omega^+_(i j)$, $omega^-_(i j)$ \ edge weights], ar,
    node(fill: rgb("#e4ecf5"), line: accent)[$bold(rho_"inferred")$ \ S11],

    grid.cell(colspan: 8, v(0.3em)),

    lab[*the patients*],
    node[IBD · IBS · CDI · CRC \ metagenomes], ar,
    node[the same three methods], ar,
    node[$omega^+_(i j)$, $omega^-_(i j)$ \ edge weights], ar,
    node(fill: rgb("#e4ecf5"), line: accent)[$bold(rho_"inferred")$ \ S11],
  )

  #v(0.55em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
      *Row 1 against row 2 --- does the inference recover the truth?* Only the
      model can be asked, because only there does a true $rho$ exist. Its
      interactions are *read off the fluxes*, never fitted.
      #v(0.25em)
      #text(size: 0.88em, fill: luma(105))[
        *S16, panel A.* The inferred $rho$ "reliably captures the qualitative
        trends of the true underlying net interaction".
      ]
    ],
    box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
      *Row 2 against row 3 --- does the model's shift look like the patients'?*
      Compared method by method, so a bias of the method shows up on both
      sides and cancels in the comparison.
      #v(0.25em)
      #text(size: 0.88em, fill: luma(105))[
        *S16* (FlashWeave) and *S17* (BEEM-Static), model beside CRC, IBD, IBS
        and CDI in each. *S18* for LIMITS --- model and IBD only, and not all
        comparisons reach significance.
      ]
    ],
  )
  #v(0.4em)
  #text(size: 0.82em, fill: luma(110))[
    Not every method reaches every row. FlashWeave and BEEM-Static are the
    cross-sectional pair and run on everything; *LIMITS needs longitudinal
    data*, so it reaches only IBDMDB, IBS and the model. FlashWeave is also run
    _heterogeneous_ on the model's thousands of samples and _non-heterogeneous_
    on the cohorts --- the same method, not an identical configuration.
  ]
]


#slide[
  = What the model is made of

  #set text(0.46em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.8em,
    titled-block(title: [A substance])[
      One of $R$ resources, each carrying an energy $E_alpha$. They are ordered,
      most energetic first, and only the first one is ever fed into the system.
    ],
    titled-block(title: [A pathway])[
      A route $alpha arrow.r beta$, carrying two numbers: the free energy it
      releases, $E_(alpha beta) = E_alpha - E_beta$, and the enzymatic cost
      $C_(alpha beta)$ of running it.
    ],
    titled-block(title: [A lineage])[
      Nothing but a *set of routes*, written as a matrix $P^i_(alpha,beta)$. 
      Two lineages differ only in which routes they hold --- never in how fast they grow or
      how well they take up a substance.
    ],
  )
  #v(0.45em)
  #text(size: 0.95em)[
    So a community is a set of overlapping metabolic routes hanging off one
    input, and *everything except that input is somebody's waste*. The medium is
    not given to the organisms; it is the thing they are collectively making.
  ]

]

#slide[
  = Everything the model assumes

  #set text(0.4em)
  #grid(
    columns: (1fr, 1fr, 1.05fr),
    column-gutter: 0.7em,
    titled-block(title: [The environment])[
      - A *chemostat*: continuous in- and outflow. Real intake and excretion
        are discrete events.
      - A *single* outflow $delta$ carries out biomass and metabolites alike.
      - Only $S_0$, the most energetic substance, is fed. Everything else
        exists because somebody secretesd it.
      - $R = 30$ substances, one per energy level, evenly spaced down to zero.
    ],
    titled-block(title: [The metabolism])[
      - *Catabolic routes only*, $E_(alpha beta) > 0$. Anabolism enters only
        indirectly.
      - The free energy of a reaction is *fully* available for growth.
      - Enzymatic cost is *identical* to energy, $C_(alpha beta) = E_(alpha beta)$.
      - $r^"max"$ and $K$ are the same for every lineage and every substance,
        so metabolism is the only axis of variation.
    ],
    titled-block(title: [The lineages])[
      - $P^i$ is *binary*, drawn at random when a lineage arrives, and *never
        changes* --- no evolution, no adaptation, no plasticity.
      - Between 1 and 10 pathways each; beyond 8, invasion never succeeds.
      - That draw at immigration is the *only* stochasticity in the model.
      - An invader persists only if its invasion fitness is positive.
      - A lineage is extinct below $10^(-4) sum_i B_i$.
    ],
  )
  #v(0.35em)
  #text(size: 0.95em)[
    The *trade-off itself is an assumption*: $gamma_i prop gamma dot g(C_T^i)$ with
    $g$ decreasing, imposed so that one lineage holding every pathway cannot
    take the system. #h(0.6em)
    #text(fill: luma(110))[
      The authors flag the chemostat idealisation and the full availability of
      free energy as the two they would relax first.
    ]
  ]
]



#slide[
  = The simulation algorithm

  #set text(0.47em)
  *Start* with one substance --- the most energetic one, the only one fed ---
  and a single lineage able to metabolise it.
  #v(0.4em)
  + Run the ecological dynamics (S14--S15) until the next invasion step.
  + Remove every lineage that has fallen below $10^(-4) sum_i B_i$.
  + Introduce one invader, its pathways drawn at random. It survives the step
    only if its *invasion fitness* --- its initial per-capita growth rate in the
    environment the residents have already built --- is positive.
  + Repeat until the ending time.
  #v(0.4em)
  #text(size: 0.92em, fill: luma(110))[
    Step 3 is the whole of the stochasticity. Everything else --- who persists,
    which substances appear, what the community ends up looking like --- follows
    deterministically from the equations and from who happened to arrive.
  ]
]

#slide[
  = The dynamics #h(0.5em) #text(size: 0.4em, fill: luma(130))[(S14--S15)]

  #set text(0.5em)
  Monod uptake $r_i (S) = r^"max" S / (K + S)$, one $r^"max"$ and one $K$ for
  every lineage and every substance\*.

  $ (dif B_i) / (dif t) = B_i (gamma_i sum_(alpha beta)^R r^"max"_(i,alpha) S_alpha / (K_(i,alpha) + S_alpha) P^i_(alpha beta) E_(alpha beta) - delta) $

  $ (dif S_alpha) / (dif t) = h_alpha + sum_i^N sum_beta^R B_i (P^i_(beta alpha) r_i (S_beta) - P^i_(alpha beta) r_i (S_alpha)) - delta S_alpha $

  #v(0.3em)
  One $delta$, the chemostat outflow, washes out biomass and metabolites alike.
  The two terms inside the substance sum are *production* and *consumption*;
  the first is the only reason anything below $S_0$ is ever available.

  #v(2.8em)
  #set text(0.85em, fill: luma(110))
    \*  From the `crossfeeding_competition.py` script:\
    _"r(S) per substance.  r_max and K are global (Table S1), so this is an
    avec, not an ivec_avec -- every type sees the same uptake curve."_

]


#slide[
  = The trade-off #h(0.5em) #text(size: 0.4em, fill: luma(130))[(S16--S18)]

  #set text(0.40em)
  Without a cost, owning every pathway is free upside and one generalist takes
  the system. So $gamma$, the *energy-to-biomass conversion*, is penalised by
  the total cost a lineage carries,
  $C_T^i = sum_(alpha beta) C_(alpha beta) P^i_(alpha beta)$:
  $ gamma_i prop gamma dot g (C_T^i), #h(1em) g "decreasing" $

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [Two families of $g()$ explored])[
      $ g(x) = b / (1 + c x^nu) #h(1.5em) "and", #h(1.5em)  g(x) = b e^(-c x) $
      #v(0.2em)
      Main text: with $b, c, and v$ being constants.
      In the first family, $b = 8$, $c = 6$, $nu = 1.1$.
      #v(0.1em)
      #text(fill: luma(110))[
        The second family is reported as giving the same qualitative results.
      ]
    ],
    titled-block(title: [The degenerate case])[
      Take $g = 1 \/ C_T$ exactly. Then growth no longer depends on the pathway
      configuration at all: every strategy is neutral, nothing is selected, and
      the community freezes once the niches are filled.
      #v(0.2em)
      #text(fill: luma(110))[
        Eq. S22, Fig. S24 --- ruled out as biologically implausible, since real
        gut communities do keep turning over.
      ]
    ],
  )

  // I m first describing the format of the figure and the caption grid, then fill it.
  // The whole figure is a grid - but the grid is part of the figure.
  #[
    #show figure: it => grid(
      columns: (auto, 1fr),
      column-gutter: 1em,
      align: horizon,
      it.body,
      text(size: 0.9em, fill: luma(110))[#it.caption.body],
    )
    #figure(
      image("figs/unrealistic2.png", height: 20%), //numbering: none,
      caption: [
        *Figure S24: Linear trade-offs yield biologically implausible dynamics.* 
        Using a linear trade-off function $𝑔(𝐶_𝑇 ) = 1\/𝐶_𝑇$ , which lacks an optimum for Eq. S21. 
        The system quickly becomes trapped in a *single community state* and exhibits negligible temporal variability, which is biologically unrealistic 
        (#link("http://dx.doi.org/10.1038/s41467-021-27098-7")[Vandeputte, et al., 2021]).
      ],
    )
  ]


]

#slide[
  = Why the trade-off needs an optimum #h(0.4em) #text(size: 0.4em, fill: luma(130))[(S19--S21)]

  #set text(0.46em)
  Assume every substance sits at a similar concentration. The per-capita growth
  rate then collapses to a function of one number, the lineage's total
  enzymatic investment:
  $ "growth rate" prop g(C_T^i) e_T^i #h(2em) arrow.r.double #h(1em) g(C_T^i) C_T^i $
  #v(0.2em)
  the second step using $C_(alpha beta) = E_(alpha beta)$.
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [What this buys])[
      The peak of $g(C_T) C_T$ predicts the *mode* of the observed distribution
      of enzymatic cost per lineage, and its flatness predicts the *width*.
    ],
    titled-block(title: [The design rule])[
      The peak must fall *below* the most energetic single pathway, or only the
      one best lineage survives. The closer the peak sits to the mode, the
      richer the community.
    ],
  )
]



#slide[
  = ENBI, and why the model came first

  #set text(0.37em)
  #grid(
    columns: (1fr, 1.12fr),
    column-gutter: 1em,
    [
      #titled-block(title: [The metric (S12)])[
        $ "ENBI" = rho_"inferred"^D - "median"(rho_"inferred"^H) $
        #v(0.2em)
        $rho_"inferred"$ *recentred on that dataset's own healthy baseline.*
        // Built on the inferred quantity, never on $rho$ 
        // --- a biomarker has to be
        // computable where no true $rho$ exists.
      ]
      #v(0.3em)
      #titled-block(title: [What it is computed on])[
        $rho_"inferred"$ is *one number per inferred network*, and a network
        needs many samples --- one sample yields none. \
        So the samples are *split by label first* and a network is then inferred per group. 
        // and subsampling each group 500 times gives the distributions in S16--S18.
      ]
      #v(0.3em)
      #titled-block(title: [Why recentre])[
        The absolute value of $rho_"inferred"$ carries the fingerprint of the
        cohort, the method and the profiler. Subtracting the healthy median
        cancels it --- hence the robustness across subsampling, geography,
        taxonomic level and profiling method (S19--S21).
      ]
    ],
    [
      #v(5em)
      #box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
        *The model is what makes ENBI a claim about ecology* rather than one
        more correlate of disease. 
        Take it away and ENBI is a number that
        happens to separate cohorts, with no account of why and no reason to
        expect it to travel --- precisely the kind of signature the study sets
        out to replace.
        // #v(0.25em)
        // ENBI *provides mechanistic insight*, namely
        // that dysbiosis is positive interactions coming to dominate. 
        // That reading is not in the data. It is imported from the model.
      ]
      // #v(0.3em)
      // #titled-block(title: [Where I would push])[
      //   True $rho$ *is* available for every model sample --- it is what sorts
      //   them into six healthy/unhealthy bins --- but it is then dropped. No
      //   figure plots it against $rho_"inferred"$: S16--S18 compare those bins,
      //   so the check is *ordinal, not a correlation*. The continuous version
      //   was one merge away.
      // ]
      #v(0.3em)
      #titled-block(title: [Α practical limit])[
        ENBI is a *cohort-level* quantity: with FlashWeave or BEEM you cannot
        compute it for one person, because you need a set of samples before
        there is a network at all. 
        Only LIMITS gives a per-individual value, and it wants $>= 20$ time points from that individual.
      ]
    ],
  )
]



#slide[
  #set text(0.85em)
  = Leap of faith: where $c^+$ and $c^-$ come from

  #set text(0.46em)
  At a sampled time the model has only $B_i$, $S_alpha$ and $P^i$, with a global
  uptake $r(S) = r^"max" S / (K + S)$. Two quantities follow --- the supplement
  never names them, but both are already sitting inside Eq. S15:

  $ u_i (alpha) = B_i thin r(S_alpha) sum_beta P^i_(alpha beta)
    #h(3em)
    e_i (beta) = B_i sum_alpha P^i_(alpha beta) thin r(S_alpha) $
  #align(center)[
    #text(size: 0.92em, fill: luma(110))[
      the rate $i$ *consumes* $alpha$ #h(5.5em) the rate $i$ *secretes* $beta$
    ]
  ]
  #v(0.3em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [Cross-feeding (S8)])[
      $ c^+_(i j) = sum_beta e_i (beta) thin u_j (beta) $
      #align(center)[#text(size: 0.9em)[$i$ secretes $beta$, $j$ eats it. Set $c^+_(i i) := 0$.]]
    ],
    titled-block(title: [Competition (S9)])[
      $ c^-_(i j) = sum_alpha u_i (alpha) thin u_j (alpha) $
      #align(center)[#text(size: 0.9em)[both reach for the same $alpha$.]]
    ],
  )
  #v(0.3em)
  The *only* difference is the index the two lineages are joined on. Collecting
  $u$ and $e$ into $N times R$ tables $U$ and $E$: #h(0.6em)
  $C^+ = E U^T$ #h(0.4em) (diagonal zeroed), #h(0.4em) $C^- = U U^T$ --- a Gram
  matrix, hence symmetric and non-negative for free.
  #v(0.3em)
  #box(width: 100%, inset: 0.45em, radius: 6pt, fill: rgb("#f5e6b8"))[
    Substitute them back and
    $ (dif S_alpha) / (dif t) = h_alpha + sum_i e_i (alpha) - sum_i u_i (alpha) - delta S_alpha $
    #v(-0.2em)
    which *is* S15. So $u$ and $e$ are the model's own substance terms before the
    sum over lineages: S15 keeps the totals, S8 and S9 keep the pairs.
  ]
]


#slide[
  = How $rho$ behaves #h(0.4em) #text(size: 0.4em, fill: luma(130))[(S10--S11)]

  #set text(0.4em)
  #align(center, image("figs/rho_ratio_saturation.png", width: 74%))
  #v(0.3em)
  The contours in A are *rays through the origin*, so $rho$ reads a ratio and
  never a quantity: a thousand weak interactions and ten strong ones return the
  same number. B is the same fact as a curve, $rho = tanh(1/2 ln(omega^+ \/ omega^-))$,
  and adds the second one --- past roughly 10:1 it *stops discriminating*. Ten
  to one gives 0.82, a hundred to one gives 0.98. All of its resolution sits
  near balance.
]

#slide[
  = $rho$ on a sparse network

  #set text(0.4em)
  #grid(
    columns: (1fr, 1.2fr),
    column-gutter: 1em,
    align: horizon,
    image("figs/rho_sparse.png", width: 100%),
    [
      *It is the same community at every point on this axis.* Its true mix of
      interactions never changes: 65% of them positive, which by $rho = 2p - 1$
      is a true $rho$ of $0.30$ --- the dashed line. The one thing that varies
      is $n = omega^+ + omega^-$, how many of those interactions the inference
      happened to recover.
      #v(0.3em)
      The band is the 95% range of what you would actually measure at each $n$;
      the dots are one such draw. At ten interactions it still reaches well
      below zero, so *the same community can be measured as healthy or as
      dysbiotic depending on nothing but how many edges came back*. Only around
      a hundred does the interval stop straddling zero, and it is not until a
      few hundred that $rho$ pins down near its true value.
      #v(0.3em)
      #box(width: 100%, inset: 0.45em, radius: 6pt, fill: rgb("#f5e6b8"))[
        Which matters here because the healthy and dysbiotic networks being
        compared need not contain the same number of edges. Two $rho$ values
        carrying different amounts of noise are not on equal footing, and
        bootstrapping over subsamples does not remove that asymmetry.
      ]
    ],
  )
]

#slide[
  = What moves $rho$ --- and what does not

  #set text(0.4em)
  #box(width: 100%, inset: 0.45em, radius: 6pt, fill: rgb("#f5e6b8"))[
    Read S8 and S9 once more: they are built from $P$, $r(S)$ and $B$. *There is
    no $gamma$ in them* --- and since $r^"max"$ and $K$ are global, $r_i (S_alpha)$
    is the same function for every lineage. *The trade-off has no term in $rho$.*
    It reaches $rho$ only through who survives, at what abundance, and what is
    left in the medium.
  ]
  #v(0.35em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [So what does the trade-off do?])[
      - Fixes the *optimal investment* $C_T^*$, the peak of $g(C_T) C_T$ --- and
        the realised distribution does peak there (S3F).
      - Governs *how long a state lasts*: communities built of lineages nearer
        that optimum are more stable (S12, Spearman $-0.51$, $p approx 10^(-5)$).
      - Makes a structured community *possible at all*. Without it: one
        generalist, and no pairs left to interact.
      - *Change its functional form and both regimes survive* (S3, S4) --- so it
        is not the knob that sets $rho$.
    ],
    titled-block(title: [What actually flips $rho$])[
      - *Composition, arriving by chance.* S13 follows one realization through
        healthy $arrow.r$ dysbiotic $arrow.r$ healthy, driven by which lineages
        happen to turn up.
      - Many lineages competing over only $R = 30$ substances $arrow.r$ forced
        overlap $arrow.r$ $c^-$ dominates $arrow.r$ $rho < 0$.
      - A thinner community *tiling the cascade*, each eating what another
        secretes $arrow.r$ $c^+$ dominates $arrow.r$ $rho > 0$.
      - S14 confirms it from the other end: dysbiotic states show more
        mutualism and less competition.
    ],
  )
  #v(0.35em)
  #text(size: 0.95em)[
    The trade-off and the growth rate decide *who is in the room*; composition
    decides whether they eat the same things or feed each other; and that alone
    is what $rho$ measures.
  ]
  #v(0.15em)
  #text(size: 0.88em, fill: luma(115))[
    Diversity tracks this loosely --- Shannon correlates negatively with $rho$
    (S15), but at a Shannon of 1.5 the net interaction can sit anywhere in
    $[-0.1, 0.7]$. Which is why the state is defined by $rho$ and not by
    diversity.
  ]
]


// =====================================================================
//  PART IΙ  — Metabolic interaction indices 
// =====================================================================
#divider([Metabolic interactions indices], [ideas for what to do with our so-far studying])


// scope chips, so each index says at a glance what it is a score *of*
#let sc-comm = chip([community], accent)
#let sc-pair = chip([pairwise], rgb("#2e7d32"))
#let sc-met  = chip([per metabolite], rgb("#c08a00"))
#let inp(body) = text(fill: luma(110))[*Input* #body]

#slide[
  = What have we studied so-far
  #set text(0.46em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    align: top,
    titled-block(title: [MW-score #sym.dash.em METABOLIC])[
      #sc-comm #sc-met
      #v(0.3em)
      Metabolic weight score. A proxy of metabolic interactions, *especially
      sequential ones*: knowing what taxa may support a certain step of a
      biogeochemical cycle, and what taxa the following one, you can assume a
      certain interaction between the two sets.
      #v(0.3em)
      #inp[ genome annotations (`.faa`) or MAGs (`.fasta`) for METABOLIC-G;
        paired-end metagenomic reads (`.fastq`) for METABOLIC-C ]
    ],
    titled-block(title: [Competition + Complementarity #sym.dash.em microbetag])[
      #sc-pair
      #v(0.3em)
      Metabolic Competition Index and Metabolic Complementarity Index. A
      *direct score for pairwise cases*, built on the seed and non-seed
      metabolites of two species: the overlap between what a species may take
      from its environment and what it can release.
      #v(0.3em)
      #inp[ GEMs ] \
      #text(fill: luma(110))[Latest implementation of the methods.]
    ],
    titled-block(title: [MIP, MRO #sym.dash.em SMETANA])[
      #sc-pair #sc-comm
      #v(0.3em)
      *MRO* #sym.dash.en Metabolic Resource Overlap: how much the species
      compete for the same metabolites. \
      *MIP* #sym.dash.en Metabolic Interaction Potential: how many metabolites
      the species can share to decrease their dependency on external resources.
      #v(0.3em)
      #inp[ GEMs ] \
      // #text(fill: luma(110))[iNAP also allegedly supports it, but is not open-source.]
    ],
  )
]

#slide[
  = Two more scores, no package
  #set text(0.46em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.2em,
    align: top,
    titled-block(title: [MES #sym.dash.em no stand-alone library])[
      #sc-met
      #v(0.3em)
      Metabolite Exchange Score. MESSI gives a _score for each individual
      metabolite_, from the balance between the number of species producing it
      and the number consuming it within a given sample. *So, not pairwise.*
      #v(0.3em)
      *The least reproducible approach so far.* Jump to Zenodo
      #link("https://zenodo.org/records/8223163")[zenodo.org/records/8223163],
      get `Marcelino_etal_MES_scripts.zip`, decompress it, and follow somehow
      the lead of the scripts in the `Differences_in_MES` folder.
    ],
    titled-block(title: [PCPS, PCMS #sym.dash.em no direct implementation either])[
      #sc-pair
      #v(0.3em)
      Potential Competition and Potential Cooperation Scores. First you need
      two kinds of media:
      #v(0.2em)
      #sym.dot.c *COMPM* #sym.dash.en competition-inducing medium \
      #sym.dot.c *COOPM* #sym.dash.en cooperation-inducing medium
      #v(0.2em)
      and for those there is
      #link("https://github.com/MSBIDynamics/ncmw/tree/main")[MSBIDynamics/ncmw].
      #v(0.3em)
      Yet it looks like there is *no package so far to calculate the actual
      scores.*

      #inp[GEMs]
    ],
  )
]

#slide[
  = But what do they actually count for?
  #set text(0.4em)
  These scores *do not* measure metabolic interactions. They measure the
  *compatibility of two reconstructed networks*, with two inference steps in
  between: genome #sym.arrow.r network (annotation, gap-filling) and network
  #sym.arrow.r behaviour (expression, regulation, who is next to whom).
  What separates them is *which environment each one quietly assumes* — and that
  assumption does most of the work.
  #v(0.35em)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 0.8em,
    align: top,
    titled-block(title: [No environment])[
      #text(fill: accent)[*Competition + Complementarity*] \
      Purely topological. A seed compound is one the network cannot make, so it
      must come from outside — but "outside" is never specified. A statement
      about graph structure.
    ],
    titled-block(title: [A derived environment])[
      #text(fill: accent)[*MIP, MRO*] \
      A minimal medium is computed first: how much do they want the same things,
      how much can the community supply itself. Potential *to grow*, which is
      not potential to interact.
    ],
    titled-block(title: [A designed environment])[
      #text(fill: accent)[*PCPS, PCMS*] \
      COMPM and COOPM are built to *force* competition or cooperation. So these
      measure the extremes — best case and worst case, not the typical one.
    ],
    titled-block(title: [The sample's own community])[
      #text(fill: accent)[*MW-score, MES*] \
      The only two that use who is actually there, and in what abundance. Still,
      producer and consumer are themselves *predicted from genomes*.
    ],
  )
  #v(0.3em)
  #set text(0.86em)
  #grid(
    columns: (1.15fr, 1fr),
    column-gutter: 1em,
    align: top,
    [
      *Fundamental, not realized.* They compute niche overlap in Hutchinson's
      _fundamental_ sense; what we want is the _realized_ one. Closing that gap
      takes measurement of another kind — isotope labelling, exometabolomics,
      co-culture against monoculture, transcriptomics.
      #v(0.1em)
      #text(fill: luma(110))[The two that use real community data are the two with
      no package behind them.]
    ],
    box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
      *Back to the model, then.* Each of these treats a metabolic trait as a
      *possession of an organism*, then builds the interaction by combining two
      possessions — the relation assembled from the parts, the environment a given
      medium rather than something the organisms make. That is precisely what
      $rho$ did not do. MIP comes closest to escaping it.
    ],
  )
]


#slide[
  #set text(0.7em)
  = MI-bench: filling the software and interpretation gap 

  #set text(0.7em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1em,
    align: top,
    titled-block(title: [A software toolkit])[
      MetabolicIndex-bench would bring together and develop *implemen-tations* for the above indices.
      #v(0.25em)
      #text(fill: luma(110))[MES and PCPS/PCMS have no
      implementation at all, so that part is *writing* them, not wrapping them.]
    ],
    titled-block(title: [Example cases])[
      Explain what each index actually measures — *what to expect* when running each index.
      #v(0.25em)
      #text(fill: luma(110))[Toy communities where the answer is known by
      construction: an obligate cross-feeder pair, a pure competitor, an
      independent pair, one that is both.]
    ],
    titled-block(title: [A case study])[
      Using a synthetic community such as *OMM#sub[12]*, highlight *what biological insight* one may gain by applying each index 
      #v(0.25em)
      #text(fill: luma(110))[Weiss et al. 2021 already give the measured _in vitro_
      // interaction network, spent-supernatant metabolomics and gapseq models —
      ground truth and models for the same twelve organisms.]
    ],
  )

  #box(width: 100%, inset: 0.55em, radius: 6pt, fill: rgb("#f5e6b8"))[
    *For the indices that use community metabolic models, how do the modelling
    choices affect the index?* 
    Consider changes in the reconstruction pipeline, the gap-filling, the assumed medium, the objective — and if the *ranking of pairs flips*, the
    index is a property of our choices, not of the organisms.
  ]

  #titled-block(title: "What do you think?", [
    #emoji.excl #emoji.lightbulb Anybody interested in this?
  ])
]



// =====================================================================
//  PROJECT 3  — dialectics on microb. communities.
// =====================================================================
#divider(
  [dialectics of microbial communities], [
    applying principles of dialectics on microbial communities 
  ]
)

// --- What dialectics claims ------------------------------------------
// For an audience that has never met the term. One law, one microbial
// example, each time. These three are Engels' (Dialectics of Nature,
// 1883) — Levins & Lewontin give four principles instead, next slide.
#slide[
  = Someo principles
  #set text(0.48em)

  _"Dialectics is nothing more than *the science of the general laws* of motion and development of nature, human society and thought."_ --  *Engels*, Anti-Dühring.

  // #text(fill: accent)[An example and an analogy: ]\
  // _there cannot be a slave without a master_ -> _there cannot be an auxotroph without a donor_ 
  // // its opposite;  dependency on the other and in a unity of their opposites.


  #titled-block(title: [The Transformation of Quantity into Quality])[
    Continuous change accumulates — and then an entity under study, _becomes_ a *different one*. \
    // #text(fill: accent)[Here:] 

  ]

  #titled-block(title: [The Unity and Struggle of Opposites])[
    An entity carries its own contradictions, and it is these contradiction that move/change it. \
    // #text(fill: accent)[Here:] a facultative anaerobe is an aerobe *and* an anaerobe at once;
    // O#sub[2] is resource and poison in the same cell on the same afternoon. The contradiction
    // is not a defect in our classification — it *is* the organism.
  ]

  #titled-block(title: [The Negation of the Negation])[
    Development is not a circle: 
    what overturns an entity is itself overturned, and something new is left standing one level up. \
    Development that proceeds in spirals, not in a straight line
    // #text(fill: accent)[Here:] an anoxic world #sym.arrow.r cyanobacteria poison it with O#sub[2]
    // #sym.arrow.r respiration turns the poison into the best electron acceptor there is.
    // And today's anaerobes live in micro-niches that aerobes themselves create.
  ]

  #v(0.15em)
  #text(size: 0.9em, fill: luma(120))[
    Not *laws* in terms of predicting, rather *guides* about _where and how to look_:\ 
    at _relations_ rather than things, at _contradictions_ rather than averages, at _processes_ rather than states.
  ]
]

// --- The ask: a reading group ----------------------------------------
#slide[
  = An idea for a book club!
  #set text(0.38em)
  #grid(
    columns: (1fr, 1.18fr, 0.46fr),
    column-gutter: 1em,
    align: top,
    [

      #titled-block(title: [_The Dialectical Biologist_ — Levins & Lewontin, Harvard UP, 1985])[
        #set text(0.95em)
        - *The Organism as the Subject and Object of Evolution* #sym.dash.em start here
        - *Dialectics and Reductionism in Ecology* #sym.dash.em what a community is
        - *Evolution as Theory and Ideology* / *Adaptation*
        - *The Problem of Lysenkoism* #sym.dash.em the cautionary one: dialectics as
          state dogma, and what it cost
        - *Conclusion: Dialectics* #sym.dash.em the four principles, last
      ]
      
      #titled-block(title: [Why this book])[
        - It discusses *key concepts* of our scientific field.
        - It is a *collection*, not monograph — we can pick, skip and reorder without losing the thread. 
        - My intention is to get a solid understanding of it and try to *translate* it in Greek.
      ]
    ],
    [
      // #titled-block(title: [_Biology Under the Influence_ — Monthly Review Press, 2007])[
      //   #set text(0.95em)
      //   31 shorter essays, many first written as columns. The ones closest to us:
      //   *Organism and Environment* #sym.dot.c *Chance and Necessity* #sym.dot.c
      //   *Does Anything New Ever Happen?* #sym.dot.c *The End of Natural History?*
      // ]
      #titled-block(title: [Details of a probable format])[
        - *One essay per session*, every three-four weeks
        - Ten-minute summary, then free discussion on:  
          - *what were the hard parts to get*, if any, (especially in terms of concepts/terms mentioned)
          - how do we feel on any *examples* mentioned in the essay -- agree/disagree, was it a fair example to actually explain the concept
          - what *other examples* may we find from our own research (or of others that we know of)
      ]

      #box(width: 100%, inset: 0.5em, radius: 6pt, fill: rgb("#f5e6b8"))[
        To me, this is what I feel my research interests lead me to.
        In case it sounds boring or whatever, it's totally fine and feel free to *save yourselves* from this rabbit hole.
      ]
    ],
    align(center + top)[
      #box(
        radius: 3pt, clip: true, stroke: 0.7pt + luma(170),
        image("figs/dialectical_biologist.jpg", width: 100%),
      )
    ],
  )
]




// -----------------
// THANKS
// -----------------
#slide[
  = Thank you!
  #v(1fr)
  #grid(
    columns: (auto, auto, 1fr),
    column-gutter: 1.2em,
    align: horizon,
    [
      #set text(size: 0.8em)
      Let's now check on what we missed or left for later #emoji.face.smile.sweat \
      #v(1em)
      Any questions, criticism or ideas?  
    ],
  )
  #v(1fr)
]

// -----------------
// EXTRAS
// -----------------
#slide[
  = Table S1

  #set text(0.4em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    titled-block(title: [Published values])[
      #table(
        columns: (auto, 1fr),
        stroke: none,
        row-gutter: 0.2em,
        column-gutter: 0.5em,
        [$gamma$],      [$1.05 dot 10^13$ cell/mol ATP],
        [$delta$],      [$1 slash 24$ h$""^(-1)$, outflow],
        [$h$],          [2 g/(L h), into $S_0$ only],
        [$K$],          [$10^(-4)$ g/L],
        [$r^"max"$],    [$10^(-10)$ g/(L cell h)],
        [$U$],          [$2 slash 3$ invasions h$""^(-1)$],
        [$e_"max"$],    [3 mol ATP/mol S],
        [$M$],          [100 g/mol],
        [$V_"colon"$],  [0.41 L],
        [$R$],          [30 substances],
      )
    ],
    titled-block(title: [Two notes on the text])[
      $M$ is a single number for every substance, although the conversion is
      written with an $M_alpha$.
      #v(0.3em)
      #text(fill: rgb("#c62828"))[
        The energy ladder actually run is $e_"max" (1 - alpha\/(R-1))$, which
        ends at exactly zero. The text gives $1 - alpha\/R$, which ends at
        $e_"max"\/R$.
      ]
      #v(0.3em)
      #text(fill: luma(110))[
        Neither changes the structure --- the lowest substance is a terminal
        sink either way --- but the ladder spacing differs by $R\/(R-1)$.
      ]
    ],
  )
]


// --- MUTED: implementation detail, not model. Delete the /* */ to restore. ---
/*
#slide[
  = Three stages, meeting on disk

  #set text(0.5em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.8em,
    titled-block(title: [`Launch_script.py`])[
      A flat parameter block and nested loops. Serialises *every*
      parameter into a single JSON string and submits one cluster job
      per realization, each with a fresh seed from `os.urandom(4)`.
    ],
    titled-block(title: [`main.py`])[
      Pure glue, no functions. Parses `sys.argv[1]`, casts every field,
      hands a `params` dict to `ee.full_model_evolution`.
    ],
    titled-block(title: [`ecologicalequations.py`])[
      The model itself, 1215 lines: ecology (ODEs), evolution
      (mutation / invasion), and all of the file writing.
    ],
  )
  #v(0.4em)
  #text(size: 0.9em, fill: luma(110))[
    Nothing is passed in memory between the simulation and the analysis
    layer --- they meet only through the files written in stage three.
  ]
]
*/

// --- MUTED: implementation detail, not model. Delete the /* */ to restore. ---
/*
#slide[
  = Reading the code: the suffix convention

  #set text(0.55em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    [
      #table(
        columns: 2,
        stroke: none,
        [`_avec`], [over *substances*],
        [`_ivec`], [over *types*],
        [`_tvec`], [over *sampled times*],
        [`_mat`],  [substance $times$ substance],
      )
    ],
    titled-block(title: [The state])[
      `B_ivec` --- biomass of each type \
      `S_avec` --- concentration of each substance
    ],
  )
  #v(0.4em)
  #text(size: 0.95em)[
    Internalise this before reading anything else: it is used without
    exception, and it is what makes the reshape gymnastics in the
    vectorised equations legible.
  ]
]
*/









// --- MUTED: implementation detail, not model. Delete the /* */ to restore. ---
/*
#slide[
  = What lands on disk

  #set text(0.45em)
  #grid(
    columns: (1.15fr, 1fr),
    column-gutter: 1em,
    [
      #table(
        columns: 2,
        stroke: none,
        column-gutter: 0.6em,
        [`params.json`],               [the full parameter set],
        [`E_avec.txt`, `D_mat.txt`],   [the fixed environment],
        [`t_data.npy`, `S_data.npy`],  [appended `np.save` blocks],
        [`B_data.pkl`, `D_data.pkl`],  [appended `pickle` blocks],
        [`identity_data.json`],        [who was alive, and when],
      )
      #v(0.3em)
      The number of types changes over time, so $B$ and $D$ are
      *ragged* --- hence pickle rather than `np.save`, and hence
      "read until EOF" on the way back in.
    ],
    titled-block(title: [A species is a string])[
      `get_pathways_id` maps each possible pathway to an integer derived
      from its two energy levels, and a type is the join of the ones it
      owns:
      #v(0.3em)
      #align(center)[`"3.7.12"`]
      #v(0.3em)
      Every species label downstream --- cohort analyses, networks,
      figures --- is one of these.
    ],
  )
]
*/

