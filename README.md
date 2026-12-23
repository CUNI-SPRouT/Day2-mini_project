<div align="center">

<a href="https://cuni-sprout.github.io/"><img src="https://cuni-sprout.github.io/assets/logo/sprout_wordmark.webp" width="320" alt="SPROuT logo: the word SPROuT in green and blue letters with leaves growing from them"></a>

<a href="https://cuni-sprout.github.io/day2/"><img src="https://cuni-sprout.github.io/assets/logo/sprout_badge_analyse_ring.png" width="132" alt="Day 2 badge: Analyse"></a>

# SPROuT Day 2 mini project: Fix this messy analysis

**A hands-on exercise to apply Day 2 concepts: code conventions, immutability, and {tidyverse} tools.**

**SPROuT: Science Powered through Reproducibility, Openness, and Teamwork** (MB120C26), a course of the Faculty of Science, Charles University. This repository holds the mini project of Day 2, ANALYSE: a messy analysis for you to clean up.

**[Day 2 slides](https://cuni-sprout.github.io/SPROuT-Day2/)** · [PDF](https://cuni-sprout.github.io/SPROuT-Day2/current/presentation.pdf) · [Day 2 repository](https://github.com/CUNI-SPRouT/SPROuT-Day2) · [Course website](https://cuni-sprout.github.io/) · [Forum](https://github.com/orgs/CUNI-SPRouT/discussions)

| **📚 Course** | **⚙️ Technical** | **✅ Exercise** |
|:---:|:---:|:---:|
| [![day: 2 of 5](https://img.shields.io/badge/day-2_of_5-357A3B?style=flat-square&labelColor=1E2A22)](https://cuni-sprout.github.io/day2/) | ![language: R](https://img.shields.io/badge/language-R-226F87?style=flat-square&labelColor=1E2A22&logo=r&logoColor=F3EFE3) | ![difficulty: beginner](https://img.shields.io/badge/difficulty-beginner-357A3B?style=flat-square&labelColor=1E2A22) |
| ![type: mini project](https://img.shields.io/badge/type-mini_project-1A5E58?style=flat-square&labelColor=1E2A22) | ![tools: tidyverse · dplyr](https://img.shields.io/badge/tools-tidyverse_%C2%B7_dplyr-226F87?style=flat-square&labelColor=1E2A22) | ![⚠️: intentionally messy](https://img.shields.io/badge/⚠️-intentionally_messy-B54A33?style=flat-square&labelColor=1E2A22) |
| ![topic: Clean code](https://img.shields.io/badge/topic-Clean_code-1A5E58?style=flat-square&labelColor=1E2A22) | ![duration: 20 min](https://img.shields.io/badge/duration-20_min-226F87?style=flat-square&labelColor=1E2A22) | [![Licence: CC BY 4.0 for content, MIT for code](https://img.shields.io/badge/CC_BY_4.0_%C2%B7_MIT_code-1E2A22?style=flat-square)](LICENSE.md) |

</div>

## About this exercise

This mini-project is part of the **SPROuT Day 2: ANALYSE** session, where you learn to write readable, transparent, scalable, and maintainable code. This practical exercise brings together all the concepts from today's course.

## How to start

Work on one laptop per group. Download the project from its [latest release](https://github.com/CUNI-SPRouT/Day2-mini_project/releases/latest): under **Assets**, click **Source code (zip)**, then unzip it. Make the folder an RStudio project: **File > New Project > Existing Directory**, then choose the unzipped folder (in Positron, open the folder with **File > Open Folder** and create an empty file called `.here` in it, so that `{here}` finds the project). Then work through the tasks below with your group.

## 🎯 Objective

Apply everything you learned today to fix a messy ecological data analysis project. Work in your group, on one laptop, to transform poor code into clean, reproducible, well-structured analysis.

## 📋 The Scenario

A colleague has shared their analysis of plant species richness patterns in dune vegetation. The analysis works, but the code is a mess! They need your help to make it reproducible and maintainable.

## 🔍 What's Wrong?

The current project has multiple issues spanning both Day 1 and Day 2 concepts:

### Day 1 Issues (Project Organization)
- No proper folder structure
- Files scattered without organization
- Absolute file paths that won't work on other computers

### Day 2 Issues (Code Quality & Analysis)
- Poor code style and naming conventions
- No script structure or documentation
- Violates immutability principles (overwrites data)
- Unclear data transformations
- Hard-to-read nested functions

## 📁 Files Provided

- `messy_analysis.R` - The terrible code you need to fix
- `data_dune.csv` - Raw dune vegetation data (DO NOT MODIFY!)
- `data_dune_env.csv` - Raw environmental data (DO NOT MODIFY!)

## 🎓 Deliverables

After fixing the project, post one reply per group to [the Day 2 mini-project thread of the forum](https://cuni-sprout.github.io/go/day2-mini/):

1. **Folder structure** - Run and copy output of:

   ```r
   library(fs)
   fs::dir_tree()
   ```

2. **One example script** - Copy the full contents of your best-fixed script (e.g., your cleaned `messy_analysis.R`, a script that runs on its own) in a markdown code block:

   ````markdown
   ```r
   # Your fixed code here
   ```
   ````

## ⏱️ Time Allocation

You have **20 minutes** in class. In your group, aim for the core:

1. Set up the folder structure and move the data into it
2. Replace the absolute paths with `{here}`
3. Clean one script, which is the one you post
4. Post the folder tree and the script to the forum (see Deliverables)

**Done when:** after you restart R (**Session > Restart R**), the script you post runs from top to bottom without errors.

If you have time, or after class: split the analysis into more scripts and fix the remaining issues.

## 💡 Tips

### Getting Started
- Set up the folder structure (`Data/Input/`, `Data/Processed/`, `R/`, etc.)
- Move raw data to `Data/Input/` and NEVER modify it

### Code Improvements
- Apply script structure with headers and sections
- Use `snake_case` for all variable names
- Add comments that explain "why" not "what"
- Convert nested functions to pipes (`|>`)
- Use {dplyr} and {tidyr} instead of base R subsetting
- Create new objects instead of overwriting
- Add new columns instead of replacing existing ones

### Collaboration
- Work on one laptop per group. One person types; the others read the instructions, find what to change and check each step.
- Change who types every five minutes, so that everyone has a turn.
- Discuss with your group which changes are most important
- Focus on Day 2 concepts (code style, immutability, pipes, tidyverse)

## 🆘 If You Get Stuck

- Work together with your group members
- Review the exercise scripts of Day 2 (`01_code_style_basics.R` to `05_tidyr_reshaping.R` in [`R/Exercises/` of the Day 2 repository](https://github.com/CUNI-SPRouT/SPROuT-Day2/tree/main/R/Exercises))
- Check the [Day 2 presentation slides](https://cuni-sprout.github.io/SPROuT-Day2/)
- Ask questions in the [forum](https://github.com/orgs/CUNI-SPRouT/discussions)

## 📄 Data and licence

The vegetation and environmental data (`data_dune.csv`, `data_dune_env.csv`) are based on the `dune` and `dune.env` datasets of the R package [vegan](https://CRAN.R-project.org/package=vegan) (GPL-2), which come from Jongman, ter Braak & van Tongeren (1987) *Data Analysis in Community and Landscape Ecology*, Pudoc, Wageningen. Their values differ from the vegan originals in part. They keep the terms of their source and are not covered by the course licence.

The exercise text is licensed under the Creative Commons Attribution 4.0 International Licence (CC BY 4.0) and the R script under the MIT Licence; see [LICENSE.md](LICENSE.md). When reusing them, credit: SPROuT: Science Powered through Reproducibility, Openness, and Teamwork (MB120C26), Ondřej Mottl and contributors, Charles University, with a link to https://cuni-sprout.github.io/.

## 📚 Related Resources

- [SPROuT Day 1](https://github.com/CUNI-SPRouT/SPROuT-Day1): Project organization and structure
- [SPROuT Day 2](https://github.com/CUNI-SPRouT/SPROuT-Day2): Code hygiene and {tidyverse}
- [R for Data Science](https://r4ds.hadley.nz/): Comprehensive guide to data science with R
- [tidyverse style guide](https://style.tidyverse.org/): Best practices for R code

## 📧 Communication

- **Forum**: [SPROuT forum](https://github.com/orgs/CUNI-SPRouT/discussions)
- **Email**: ondrej.mottl@natur.cuni.cz
- **Course website**: [cuni-sprout.github.io](https://cuni-sprout.github.io/)

---

Good luck! 🚀

**Instructor**: Ondřej Mottl  
**Institution**: Department of Botany, Faculty of Science, Charles University  
**Laboratory**: [Laboratory of Quantitative Ecology](https://ondrejmottl.github.io/lab/about_the_lab.html)
