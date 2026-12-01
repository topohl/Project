# Hello world 

# Project

Git and GitHub | Lab retreat

Example analysis of mouse activity in control (CON) and social instability stress (SIS) groups.

## Workshop

[Exercises](workshop/EXERCISE.md) · [RStudio setup](workshop/RSTUDIO.md) · [Session plan](workshop/INSTRUCTOR.md)

For the browser exercises you only need a GitHub account and access to this repository. For the R exercises, install R and RStudio beforehand.

## Analysis

Clone the repository and open `Project.Rproj` in RStudio. Open [activity_analysis.R](analysis/activity_analysis.R) and click **Source**, or run the following in the Console:

```r
source("analysis/activity_analysis.R")
```

The analysis uses base R. Input data and column definitions are in [data/](data/README.md). Figures and model outputs are written to `results/`.

## Analysis history

Open the [R script](analysis/activity_analysis.R) and select **History**.

| Version | Commit | Change |
| --- | --- | --- |
| 1 | [Initial analysis](https://github.com/topohl/Project/commit/ba9ec7fe799aeea79165e56d56f697aa420e4c42) | Group means and bar plot |
| 2 | [Improve visualization](https://github.com/topohl/Project/commit/c09feb558b302ecb71182ee6505f0308e3cdb024) | Boxplots and individual observations |
| 3 | [Add batch adjustment](https://github.com/topohl/Project/commit/1bd3113cd96d5ee89534ce5fdb39337bb29d2673) | Group-only and batch-adjusted models |
| 4 | [Check and document](https://github.com/topohl/Project/commit/78cd122322ecb17f299680a1e3cf7994b1e1ea2e) | Input checks and saved results |

[Compare versions 1 and 4](https://github.com/topohl/Project/compare/ba9ec7fe799aeea79165e56d56f697aa420e4c42...78cd122322ecb17f299680a1e3cf7994b1e1ea2e)

## Files

```text
Project.Rproj
analysis/       R scripts
data/           Example data and metadata
workshop/       Exercises and instructions
.presentation/  Slides
results/        Generated outputs (local)
```
