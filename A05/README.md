# BDA400 Assignment 5 - Priya Bhatia

Technical Analysis using R, Development Phase.

## Run
Open R/RStudio with TechnicalAnalysis/A05 as the working directory:

```r
source("tests.R")
source("run_analysis.R")
```

Or run `Rscript tests.R` and `Rscript run_analysis.R` from A05.
No third-party packages or internet downloads are required.

Nine functions are in separate files matching the assignment templates.
`load_all.R` loads dependencies in order. Data are the saved AAPL, MSFT and JPM
historical CSVs from Priya's Assignment 2 (Yahoo Finance; January-June 2025).

## Verified execution
R 4.5.0: 38 checks passed. Analysis ran for 122 observations per symbol.
Independent Python verification matched 2,463 calculated cells and all dates.
Outputs, charts and logs are retained under outputs/.

## Explicit algorithm conventions
- SMA returns n - period + 1 values; stock workflow prepends warm-up NA values.
- EMA starts from the first input price, as specified.
- stdev uses denominator n, not n - 1.
- linreg retains the handout's literal subset boundaries. At offset zero,
  this can select length + 1 observations; see PDF explanation.
- RSI emits the seeded average once, then applies Wilder smoothing to later
  changes; it avoids the double-counted seed change in the pseudocode.
- StochRSI follows full-series normalization and K/D smoothing in the handout.
  It is retrospective and excluded from causal trading rules.
- Crossing outputs use character labels from the pseudocode, not logicals.

## Repository publication
The local Git repository is provided as TechnicalAnalysis.bundle in the package.
Restore it with:

```sh
git clone TechnicalAnalysis.bundle TechnicalAnalysis
```

The extracted TechnicalAnalysis/A05 folder can also be uploaded directly to
GitHub. Create/use the TechnicalAnalysis repository, publish this A05 folder,
and add its actual online URL to the PDF cover page before LMS submission.
Online publication is pending GitHub connection; no public URL is fabricated.
