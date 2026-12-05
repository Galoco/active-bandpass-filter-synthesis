# 8th-order active band-pass filter: synthesis and sensitivity

Design of an 8th-order band-pass filter covering the audio band (20 Hz – 20 kHz), built as four second-order stages, each with a different active topology. Standard component values are chosen by search in MATLAB, sensitivities are computed symbolically, and every stage is verified in NI Multisim.

![Multisim simulation of the complete filter (four stages in cascade)](docs/img/final-filter-multisim.png)

| | |
|---|---|
| **Date** | July – August 2024 (report on 1 Aug 2024) |
| **Course** | Sintesi dei Circuiti, Università degli Studi di Roma "Tor Vergata" (exchange semester) |
| **Type** | Final course project (*tesina*), individual |
| **Author** | Galileo Cofone Polack |

## Academic objective

Design an 8th-order band-pass filter with a 20 Hz – 20 kHz passband using at least four different active configurations, and analyse how sensitive it is to component tolerances.

## What was done

1. **Approximation.** Starting point: a 4th-order Butterworth low-pass, chosen for its maximally flat passband (no ripple or resonances in the audio band). A low-pass → band-pass transformation turns it into an 8th-order band-pass, factored into four second-order sections (ω₀, Q, gain per section).
2. **Four topologies, one per section:**
   - Tow-Thomas (low-pass biquad, low sensitivity, independent tuning of ω₀ and Q);
   - State-variable filter;
   - Sallen-Key low-pass;
   - Infinite-gain single-amplifier (IGSA) high-pass.
3. **Component selection.** For each stage, a MATLAB search tries every combination of standard E12 resistors and capacitors and keeps the one with the smallest error in ω₀, Q and gain. In the IGSA stage, for example, the errors are below 0.4 % in ω₀, 0.5 % in Q and 1 % in gain.
4. **Sensitivity analysis.** Symbolic transfer functions (Symbolic Math Toolbox) give the sensitivity of each stage to every R and C, plotted against frequency. It is low around the cut-off frequencies.
5. **Verification.** Each stage and the full cascade H = H₁·H₂·H₃·H₄ were simulated in Multisim and compared with the ideal response.

The full design is in the report: [docs/report-it.pdf](docs/report-it.pdf) (in Italian).

## Repository layout

```
src/trans_passa_banda.m    Butterworth → band-pass transformation; saves the section parameters
                           (risultati.mat) and transfer functions (dennum.mat)
src/passa_banda_tesina.m   standard-value component search for each stage
src/sensibilita.m          symbolic sensitivity analysis
src/Untitled2.m            checks of each stage against its target transfer function
multisim/tesina.ms14       Multisim schematic of the complete filter
docs/                      report and figures
```

Run `trans_passa_banda.m` first: it generates the `.mat` files that the other scripts load.

## Private materials

Some material stays in a private companion repository (`active-bandpass-filter-synthesis-private`):

```
active-bandpass-filter-synthesis-private/
├── versiones-anteriores/   earlier scripts, weekly Multisim circuits of the course, first report version
└── material-curso/         course notes on filter design and sensitivity
```

The earlier scripts and circuits can be requested by email: **gcofone@fi.uba.ar**. The course notes are not shared.

## About this repository

Claude (Anthropic's AI assistant) may appear in this repository's contributor list because it was used in 2026 to organize the files and prepare them for GitHub. The project work itself was done by the author listed above.

## License

MIT, see [LICENSE](LICENSE).
