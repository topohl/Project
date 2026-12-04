# hirdr
# GitHub exercises

Work in pairs for the browser exercises. Use one GitHub account per person, and swap the contributor/reviewer roles after the first pull request.

Start on [main](../README.md). Use a separate branch for each exercise that involves editing files. Ask us if you need write access.

## 1. What changed in the analysis? (10 min)

Open [activity_analysis.R](../analysis/activity_analysis.R) and click **History**.

1. Find the first version of the script. What did it calculate?
2. Find the commit that introduced individual data points in the figure. Which lines were added or removed?
3. Find the commit that added batch to the model. How did the model formula change?
4. Open the diff between versions 1 and 4 (linked in the main README). Where did the input checks and output files come from?

Discuss: A reviewer asks which script generated a figure six months ago. What would you need to record to answer that question? Is a commit hash alone sufficient?

## 2. Make a change on your own branch (15 min)

Use the browser; no local installation is required.

1. From the repository's branch selector, create `exercise/<your-initials>-<number>` from `main`, replacing the placeholders with your own identifier (e.g. `exercise/tp-1`).
2. On that branch, use **Add file > Create new file**. Name the file `workshop/contributions/tp-1.md`, replacing `tp-1` with your identifier.
3. Inspect the [CSV](../data/example_data.csv) and [data dictionary](../data/README.md). Write a short analysis note containing:
   - one check you would run before analysing the data;
   - one limitation of the design or the analysis;
   - one detail you would need to reproduce a figure from a real experiment.
4. Commit to your exercise branch. Use a message that describes the change, e.g. `Document activity data QC checks`.
5. Open a pull request with your branch as the compare branch and `main` as the base. Write a short description of what you checked.

Check the branch name before committing. Please don't merge exercise PRs into `main`.

## 3. Review a colleague's pull request (10 min)

Open another pair's pull request.

- Read the description and inspect **Files changed**. Does the proposed change match the description?
- Leave one specific comment or question on a line of the diff, rather than a general "looks good".
- The contributor responds, makes a follow-up commit on the same branch if needed, and checks that the PR updates automatically.

Discuss the difference between a review comment, a commit and a pull request. Would you approve the change as it stands? Use a comment or review; don't merge the PR.

## 4. Open an issue for an analysis improvement (5 min)

If issues are enabled, create a small issue describing a real improvement to the example analysis. Include the current behaviour, the proposed change and how you would check it. For instance, the group summary does not contain sample sizes or a measure of variability.

Prefix the title with `[Workshop]`. If you tackle the issue in exercise 5, reference its number in the PR description (e.g. `Related to #12`, using your actual issue number). Don't use a closing keyword unless the issue should close when the PR merges.

## 5. Extend the R analysis (15–20 min; optional)

Use a fresh branch from `main`. Pick one task:

| Task | Expected change |
| --- | --- |
| A. Descriptive statistics | Add a separate summary with n, mean, median and SD per group, without changing the existing mean output. |
| B. Batch QC | Print a group-by-batch count table before fitting the model. |
| C. Figure | Add the number of animals in each group to the plot labels. |
| D. Input validation | Add a check for empty mouse IDs and explain why it matters. |

Open `Project.Rproj` and follow the [RStudio instructions](RSTUDIO.md) to create a branch, edit the script and run it. From the Console:

```r
source("analysis/activity_analysis.R")
```

Check the output against the data dictionary. Each group has 12 rows and each batch has three animals per group. Inspect the figure and the model output. If you cannot run R, mark the change as not run in the PR.

Commit the script change and open a small PR. The description should say what changed, why, and how you tested it. Do not commit the generated `results/` directory.

### Other editors

You can also use GitHub Desktop with any editor, or Git in the terminal. Run `Rscript analysis/activity_analysis.R` from the project root and inspect the diff before committing.

## 6. Resolve a merge conflict (optional, in pairs)

Ask a presenter to set up a disposable shared base branch and two branches from it. Both participants should edit the same sentence in a small Markdown file, independently.

Open both pull requests into the disposable base branch (not `main`). After the first PR is merged, inspect the second. Resolve the conflicting sentence in GitHub's conflict editor if available, retaining the agreed wording; otherwise work through it with a presenter locally. Review the resolved diff before merging.

What caused the conflict? Why can Git combine some changes automatically but not this one?

