# Smartphone Addiction Is About More Than Screen Time

**A data-visualisation story exploring which behaviours, lifestyle habits and psychological factors go with smartphone addiction, using data on ~6,000 people.**

![R](https://img.shields.io/badge/Tool-R%20%7C%20ggplot2-276DC3) ![Focus](https://img.shields.io/badge/Focus-Data%20Storytelling%20%7C%20Visualisation-2ea043)

<p align="center">
  <img src="figures/07_behaviour_patterns_by_addiction_category.png" width="620" alt="Apps used, gaming time and sleep by addiction category">
  <br><em>As addiction severity rises, users open more apps, game more and sleep less.</em>
</p>

---

## Table of Contents
- [About Me](#about-me)
- [Project Overview](#project-overview)
- [Key Insights](#key-insights)
- [Data](#data)
- [Methodology](#methodology)
- [The Data Story](#the-data-story)
- [Limitations & Next Steps](#limitations--next-steps)
- [Repository Structure](#repository-structure)
- [Skills Demonstrated](#skills-demonstrated)

---

## About Me

Hi! I'm a data scientist in training who likes turning data into clear visual stories that people can act on.

<!-- Edit this paragraph to fit your own background and goals -->
I chose this project for my portfolio because it focuses on communication: picking the right chart for each question, designing for a non-technical audience, and building a narrative from context to insight.

- 💼 **LinkedIn:** [your-linkedin](https://www.linkedin.com/in/your-profile)
- 📧 **Email:** your.email@example.com
- 🌐 **Portfolio:** [your-site](https://your-site.example)

---

## Project Overview

Smartphones are part of almost every part of daily life, and concern is growing about how dependence on them affects mental health, lifestyle and social connection. This project asks:

> **What influences smartphone addiction, beyond screen time alone?**

The audience is students, educators and everyday smartphone users. The project is told as a three-part story:

| Part | Goal | Charts |
|------|------|--------|
| **1. Context** | Who are the users, and how do they use their phones? | Bar charts, histogram |
| **2. Exploration** | How is addiction distributed, and do anxiety or social interaction explain it? | Histogram, box plot, scatter plot |
| **3. Insight** | Which behaviours set highly addicted users apart? | Faceted box plot |

---

## Key Insights

- 📱 **Addiction scores sit at the top of the scale.** More than 3,000 of the ~6,000 users have the maximum addiction score of 10.
- 😟 **Anxiety alone doesn't explain addiction.** Median anxiety is a little higher for moderately and severely addicted users (about 6 vs 5), but the mean is almost the same in all groups (about 5.5) and the groups overlap heavily.
- 🤝 **Daily usage hardly relates to social interaction.** The trend line is close to flat.
- 🎮 **Behaviour shifts with severity.** Compared with slightly addicted users, severely addicted users:
  - use **more apps each day** (median about 13 vs 7)
  - spend **more time gaming** (about 1.6 vs 0.6 hours)
  - **sleep less** (about 6.4 vs 7.3 hours)
- 🧩 **Takeaway:** smartphone addiction looks like a broader lifestyle pattern, not just time spent on a device.

*Median values are approximate, read from the charts.*

---

## Data

- **Source:** [Phone Addiction dataset](https://www.kaggle.com/datasets/kirtansukhadiya/phoneaddiction/data) on Kaggle (Sukhadiya, 2025). It's a CSV of about 6,000 anonymised individuals.
- **Variables** (22 after preparation):

| Group | Examples |
|-------|----------|
| Demographics | Age, gender |
| Usage behaviour | Daily usage hours, phone checks per day, apps used daily, screen time before bed, usage purpose |
| Lifestyle | Sleep hours, exercise hours, gaming time |
| Mental health | Anxiety, depression, self-esteem |
| Social | Social interaction, family communication |
| **Outcome** | **Addiction level (1–10)** |

**Data preparation**
- Removed the `Name` and `Location` columns, which weren't needed for the analysis.
- Created **`Age_Group`**: Child, Teen, Young Adult, Adult, Middle Age, Old.
- Created **`Addiction_Category`**: Slightly, Moderately or Severely Addicted, based on the 1–10 addiction score.

See [`data/README.md`](data/README.md) for how to download the data.

---

## Methodology

All charts were built in **R** with **ggplot2**. The code is in [`R/analysis.R`](R/analysis.R).

Each chart was chosen for the question it answers:

| Question | Chart | Why this chart |
|----------|-------|----------------|
| How many users are in each age group? | Bar chart | Simple comparison across categories |
| What do people use their phones for? | Bar chart, top category highlighted | Draws the eye to the key category |
| How are daily usage hours spread out? | Histogram | Shows the shape of a continuous variable |
| How are addiction scores spread out? | Histogram, top score highlighted | Shows how many users are at the top of the scale |
| Does anxiety rise with addiction? | Box plot with means marked | Compares spread, median and mean across groups |
| Does usage relate to social interaction? | Scatter plot with a trend line | Shows the relationship between two numeric variables |
| Which behaviours separate the groups? | Faceted box plot | Compares several variables side by side |

**Design choices**
- A consistent, muted palette (blue, brown and green) throughout.
- One accent colour per chart to highlight the key bar.
- Each chart title is phrased as a question so readers know what to look for.
- Subtitles explain how to read the chart (for example, "Black diamonds indicate mean anxiety score").

---

## The Data Story

### Part 1 — Who are the users?

<p align="center"><img src="figures/01_age_group_distribution.png" width="560" alt="Age group distribution"></p>

Teens are by far the largest group (3,242 users, over half the sample). Older adults are the next largest (908).

<p align="center"><img src="figures/02_phone_usage_purpose.png" width="560" alt="Phone usage purpose"></p>

Usage purposes are almost evenly split. Browsing is slightly ahead (1,254), and gaming (1,148) and social media (1,150) are at the bottom.

<p align="center"><img src="figures/03_daily_usage_histogram.png" width="560" alt="Daily usage histogram"></p>

Daily usage is roughly bell-shaped with a slight right skew. Most people use their phone about 4–6 hours a day, with the peak near 5 hours (over 700 users).

### Part 2 — Exploring addiction

<p align="center"><img src="figures/04_addiction_score_distribution.png" width="560" alt="Addiction score distribution"></p>

Addiction scores are heavily left-skewed: more than 3,000 users are at the maximum of 10. To compare groups, I grouped scores into **Slightly**, **Moderately** and **Severely Addicted** categories.

<p align="center"><img src="figures/05_anxiety_by_addiction_category.png" width="560" alt="Anxiety by addiction category"></p>

Median anxiety is a little higher for moderately and severely addicted users. However, the means are almost identical and the boxes overlap heavily, so anxiety alone doesn't explain addiction.

<p align="center"><img src="figures/06_social_interaction_vs_usage.png" width="560" alt="Social interaction vs daily usage"></p>

There is no clear relationship between daily usage and social interaction, and the trend line is nearly flat. The points form horizontal bands because social interaction is recorded as whole-number scores from 0 to 10, which also limits what a scatter plot can show.

### Part 3 — What sets highly addicted users apart?

<p align="center"><img src="figures/07_behaviour_patterns_by_addiction_category.png" width="620" alt="Behaviour patterns by addiction category"></p>

As severity rises, the number of apps used each day and gaming time both go up, and sleep goes down. The pattern is consistent across the three groups. **Addiction shows up across several areas of daily life, not just in screen time.**

📄 The full written report is in [`report/Smartphone_Addiction_Report.pdf`](report/Smartphone_Addiction_Report.pdf).

---

## Limitations & Next Steps

- **Ceiling effect.** Over half the users have the maximum addiction score, which limits how well the scale separates them.
- **Descriptive only.** The patterns are visual associations. They haven't been tested statistically and don't show cause and effect.
- **Coarse scales.** Variables scored from 0 to 10 (anxiety, social interaction) produce banded scatter plots. A jittered scatter plot or a heatmap would show them better.
- **Possible next steps:**
  - Add significance tests (for example, Kruskal–Wallis) to support the visual patterns.
  - Fit a model (for example, ordinal regression or a random forest) to rank which factors matter most.
  - Build an interactive dashboard with Shiny or Tableau.

---

## Repository Structure

```
├── README.md
├── R/
│   └── analysis.R                        ← data preparation and all 7 ggplot2 charts
├── figures/                              ← exported charts
├── report/
│   └── Smartphone_Addiction_Report.pdf   ← full written report
└── data/
    └── README.md                         ← dataset source and download steps
```

---

## Skills Demonstrated

`Data storytelling` · `ggplot2` · `R` · `Chart selection` · `Visual design & colour` · `Data cleaning & feature engineering` · `Exploratory data analysis` · `Writing for a non-technical audience`

---

## References

- Sukhadiya, K. (2025). *Phone Addiction* [Dataset]. Kaggle. https://www.kaggle.com/datasets/kirtansukhadiya/phoneaddiction/data
- Wacks, Y., & Weinstein, A. M. (2021). Excessive smartphone use is associated with health problems in adolescents and young adults. *Frontiers in Psychiatry, 12*, 669042. https://doi.org/10.3389/fpsyt.2021.669042
