# Statistical Modeling Project (R): MLE, LARS, and GLMNET

Portfolio-ready academic project on statistical modeling and optimization in R.

Main topics covered:
- Maximum Likelihood Estimation (MLE) with Newton/Quasi-Newton ideas
- `optim()` and `mle2()` for parameter estimation
- Multiple linear regression with `lars` and `glmnet`
- Model selection via cross-validation

## Project structure

```text
PROGETTO_STATISTICA/
|-- scripts/
|   |-- install_packages.R
|   |-- newton_quasi_newton_mle.R
|   `-- lars_glmnet_obesity.R
|-- data/
|   `-- raw/
|       |-- train_tickets.csv
|       |-- cumulative_co_emissions.csv
|       `-- .gitkeep
|-- docs/
|   |-- report/
|   |   |-- roberto_proscia_745809.Rmd
|   |   `-- proscia_dm_745809.pdf
|   |-- archive/
|-- .gitignore
`-- README.md
```

## What I changed

- Preserved documentation in `docs/report/`
- Avoided committing all photos by ignoring `docs/assets/*`
- Converted documented analyses into runnable R scripts:
  - `scripts/newton_quasi_newton_mle.R`
  - `scripts/lars_glmnet_obesity.R`

## Setup

Install required R packages:

```r
source("scripts/install_packages.R")
```

## Run scripts

### 1) MLE + Quasi-Newton examples

```r
source("scripts/newton_quasi_newton_mle.R")
```

This script reproduces:
- synthetic Gaussian MLE example (`optim`, `mle2`)
- realistic dataset example (`train_tickets.csv`) with Hessian-based standard error

### 2) LARS + GLMNET examples

```r
source("scripts/lars_glmnet_obesity.R")
```

This script requires:
- `data/raw/ObesityDataSet_raw_and_data_sinthetic.csv`

Dataset is intentionally not bundled by default.  
Download it from UCI and place it in `data/raw/`.

## Notes

- `docs/assets/` contains image files used in old Rmd rendering and is excluded from GitHub tracking.
- Reports and sources are preserved in `docs/report/`.

## Suggested GitHub repo name

`statistical-modeling-r-mle-lars-glmnet`

## Suggested first commit message

`Initial commit: statistical modeling project with reproducible R scripts and preserved documentation`

