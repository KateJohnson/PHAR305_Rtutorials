# Tutorial 1: Getting Started with R, RStudio and Quarto
Your Name
2027-01-11

# Welcome

In this tutorial you will:

1.  Check that R, RStudio and the required packages are installed
    correctly.
2.  Become familiar with the RStudio interface.
3.  Learn how to run basic R commands and code chunks.
4.  Load a dataset into R and explore its structure.

**How to use this document:** Grey boxes contain R code. To run a code
chunk, click the green **Run Current Chunk** button (triangle icon) at
the top-right of the box. Some chunks are left empty for you to
complete.

If you encounter any errors or difficulties, refer to the
**Troubleshooting** section of the course README for guidance.

# Part 1: Load the Required Package

Before working with data in R, we need to load the packages required for
this tutorial.

## 1.1 Load the tidyverse

The `tidyverse` is a collection of R packages used for importing,
organizing, and analyzing data.

Run the following code chunk:

``` r
library(tidyverse)
```

    ── Attaching core tidyverse packages ──────────────────────── tidyverse 2.0.0 ──
    ✔ dplyr     1.2.0     ✔ readr     2.2.0
    ✔ forcats   1.0.1     ✔ stringr   1.6.0
    ✔ ggplot2   4.0.2     ✔ tibble    3.3.1
    ✔ lubridate 1.9.5     ✔ tidyr     1.3.2
    ✔ purrr     1.2.1     
    ── Conflicts ────────────────────────────────────────── tidyverse_conflicts() ──
    ✖ dplyr::filter() masks stats::filter()
    ✖ dplyr::lag()    masks stats::lag()
    ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors

# Part 2: The RStudio Layout

RStudio is divided into four panes:

| Pane | Location | What it is for |
|----|----|----|
| **Source / Script Editor** | Top-left | Where you open, write and save files, like this one |
| **Console** | Bottom-left | Where R runs code. You can also type code here directly at the `>` |
| **Environment** | Top-right | Lists the objects (data, values) that R currently has in memory |
| **Files / Plots / Packages / Help** | Bottom-right | Browse files, view plots, see installed packages, and read help pages |

## 2.1 Try the Console

Click in the **Console** (bottom-left), type the line below at the `>`
prompt, and press **Enter**:

    2 + 2

R prints `[1] 4`. The `[1]` just means “this is the first value of the
result”.

Code typed in the Console runs once and is **not saved**. Code written
in a file (like this one) is saved, so you can run it again later. For
the tutorials, write your code in the code chunks in this file.

## 2.2 Run code from this file

Now run the same calculation from the chunk below. Click on the line
`2 + 2` and press **Cmd + Return** (Mac) or **Ctrl + Enter** (Windows).

``` r
2 + 2
```

    [1] 4

The result appears in two places: directly **below the chunk** in this
file, and in the **Console**, where you can see the code that was sent
and its output. This is how you will run most of your code in the
tutorials.

## 2.3 Create an object and watch the Environment pane

In R, you store a value by giving it a name with the **assignment
arrow** `<-`. Run the chunk below, then look at the **Environment** pane
(top-right). You should see `dose_mg` listed with the value 500.

``` r
dose_mg <- 500
dose_mg
```

    [1] 500

You can use the object in calculations. For example, the total dose over
3 doses per day for 7 days:

``` r
dose_mg * 3 * 7
```

    [1] 10500

## 2.4 Your turn

A town has a population of **25,000** people. Over one year, **150** new
cases of type 2 diabetes were diagnosed.

In the empty chunk below:

1.  Create an object called `new_cases` that stores the number of new
    cases, and an object called `population` that stores the population
    size.
2.  Use these objects to calculate the **incidence of type 2 diabetes
    per 1,000 people per year**: divide the new cases by the population,
    then multiply by 1,000.

Check that `new_cases` and `population` appear in the Environment pane.

``` r
new_cases <- 150
population <- 25000
new_cases / population * 1000
```

    [1] 6

# Part 3: The Structure of a Quarto Document

This file is a **Quarto document** (`.qmd`). It has three kinds of
content.

## 3.1 The YAML header

The section at the very top of this file, between the two lines of
`---`, is called the **YAML header**. It holds settings for the
document, such as the title, author and output format.

**Try it:** Scroll to the top of this file and replace `Your Name` with
your own name.

## 3.2 Text

Everything outside the code chunks is ordinary text. You can format it
with simple symbols, called **Markdown**:

| You type             | You get           |
|----------------------|-------------------|
| `**bold text**`      | **bold text**     |
| `*italic text*`      | *italic text*     |
| `# Heading`          | A large heading   |
| `## Smaller heading` | A smaller heading |
| `- item`             | A bullet point    |

If you prefer, click **Visual** at the top-left of the editor to switch
to a word-processor-style view. Click **Source** to switch back. Either
view is fine.

## 3.3 Code chunks

R code goes inside **code chunks**. In the **Source** view, a chunk
starts with ```` ```{r} ```` and ends with ```` ``` ````:

``` r
dose_mg * 2
```

    [1] 1000

To run R code in this worksheet:

- **Run a code chunk:** Click the green **Run Current Chunk** button
  (triangle icon) at the top-right of the chunk.
- **Run a single line:** Press **Ctrl + Enter** (Windows) or **Cmd +
  Return** (Mac).

Lines beginning with `#` are comments. R ignores these lines, so they
can be used to explain what the code does.

## 3.4 Render the document

**Rendering** runs the R code in your Quarto document and creates a
formatted Markdown (`.md`) file containing your text, code, and results.
Markdown files display nicely on GitHub.

1.  Save your `.qmd` file (**Ctrl + S** on Windows, **Cmd + S** on Mac).
2.  Click **Render** at the top of the RStudio editor.
3.  Once rendering is complete, a preview will open displaying your
    worksheet, code, and results.
4.  The `.md` file will be saved in the same folder as your `.qmd` file.

**Note:** Saving preserves your editable `.qmd` file, while rendering
generates the formatted `.md` version.

The document will **not render if any code chunk produces an error**. If
rendering fails, check the error message to identify which code chunk
caused the problem, fix it, and render again.

# Part 4: Load a Dataset

## 4.1 About the data

The file `bp_trial.csv` (in the `data` folder) contains **simulated**
data from a trial of a blood pressure drug. 120 patients with high blood
pressure were given either **Drug A** or a **Placebo** for 8 weeks.

| Column          | Description                                           |
|-----------------|-------------------------------------------------------|
| `patient_id`    | Patient ID                                            |
| `treatment`     | `Drug A` or `Placebo`                                 |
| `age`           | Age in years                                          |
| `sex`           | `Female` or `Male`                                    |
| `weight_kg`     | Body weight in kg                                     |
| `sbp_baseline`  | Systolic blood pressure at the start (mmHg)           |
| `sbp_week8`     | Systolic blood pressure after 8 weeks (mmHg)          |
| `adverse_event` | Whether the patient had an adverse event (`Yes`/`No`) |

A `.csv` (comma-separated values) file is a spreadsheet saved as plain
text. Each row is one patient and each column is one variable.

## 4.2 Read the data into R

The `read_csv()` function (from the tidyverse) reads a `.csv` file. We
store the result as an object called `bp`.

``` r
bp <- read_csv("data/bp_trial.csv")
```

    Rows: 120 Columns: 8
    ── Column specification ────────────────────────────────────────────────────────
    Delimiter: ","
    chr (4): patient_id, treatment, sex, adverse_event
    dbl (4): age, weight_kg, sbp_baseline, sbp_week8

    ℹ Use `spec()` to retrieve the full column specification for this data.
    ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

R prints a short summary of the columns it found. `chr` means a column
contains text (character) and `dbl` means it contains numbers. `bp` now
appears in the **Environment** pane.

If you get an error saying the file does not exist, make sure you are
running the code **from this file** (not by copying it into the
Console), and that the `data` folder is in the same folder as this file.

## 4.3 Look at the data

To display the dataset in R, run:

``` r
bp
```

    # A tibble: 120 × 8
       patient_id treatment   age sex    weight_kg sbp_baseline sbp_week8
       <chr>      <chr>     <dbl> <chr>      <dbl>        <dbl>     <dbl>
     1 P018       Drug A       44 Female      67            158       143
     2 P092       Placebo      44 Female      71.8          150       153
     3 P103       Placebo      87 Male        76.6          162       174
     4 P100       Placebo      56 Female      76.8          173       182
     5 P042       Drug A       59 Female      78.4          136       131
     6 P095       Placebo      66 Male        85.8          156       160
     7 P070       Placebo      58 Male       105.           156       167
     8 P001       Drug A       66 Female      58.6          161       157
     9 P011       Drug A       66 Female      71            153       154
    10 P073       Placebo      66 Male        81.6          144       159
    # ℹ 110 more rows
    # ℹ 1 more variable: adverse_event <chr>

To examine the dataset’s structure, run:

``` r
glimpse(bp)
```

    Rows: 120
    Columns: 8
    $ patient_id    <chr> "P018", "P092", "P103", "P100", "P042", "P095", "P070", …
    $ treatment     <chr> "Drug A", "Placebo", "Placebo", "Placebo", "Drug A", "Pl…
    $ age           <dbl> 44, 44, 87, 56, 59, 66, 58, 66, 66, 66, 65, 65, 66, 65, …
    $ sex           <chr> "Female", "Female", "Male", "Female", "Female", "Male", …
    $ weight_kg     <dbl> 67.0, 71.8, 76.6, 76.8, 78.4, 85.8, 104.6, 58.6, 71.0, 8…
    $ sbp_baseline  <dbl> 158, 150, 162, 173, 136, 156, 156, 161, 153, 144, 146, 1…
    $ sbp_week8     <dbl> 143, 153, 174, 182, 131, 160, 167, 157, 154, 159, 122, 1…
    $ adverse_event <chr> "No", "No", "No", "Yes", "No", "No", "No", "No", "Yes", …

To see the whole dataset like a spreadsheet, click on `bp` in the
**Environment** pane. It opens in a new tab in the Source pane.

## 4.4 Your Turn

1)  Import `bp_trial.csv` again, but this time save it as an object
    called `trial_data`.

*Hint: Use `read_csv()`.*

``` r
trial_data <- read_csv("data/bp_trial.csv")
```

    Rows: 120 Columns: 8
    ── Column specification ────────────────────────────────────────────────────────
    Delimiter: ","
    chr (4): patient_id, treatment, sex, adverse_event
    dbl (4): age, weight_kg, sbp_baseline, sbp_week8

    ℹ Use `spec()` to retrieve the full column specification for this data.
    ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.

2)  Click on `trial_data` in the **Environment** pane to view it like a
    spreadsheet. Then use `glimpse()` to examine its structure.

``` r
glimpse(trial_data)
```

    Rows: 120
    Columns: 8
    $ patient_id    <chr> "P018", "P092", "P103", "P100", "P042", "P095", "P070", …
    $ treatment     <chr> "Drug A", "Placebo", "Placebo", "Placebo", "Drug A", "Pl…
    $ age           <dbl> 44, 44, 87, 56, 59, 66, 58, 66, 66, 66, 65, 65, 66, 65, …
    $ sex           <chr> "Female", "Female", "Male", "Female", "Female", "Male", …
    $ weight_kg     <dbl> 67.0, 71.8, 76.6, 76.8, 78.4, 85.8, 104.6, 58.6, 71.0, 8…
    $ sbp_baseline  <dbl> 158, 150, 162, 173, 136, 156, 156, 161, 153, 144, 146, 1…
    $ sbp_week8     <dbl> 143, 153, 174, 182, 131, 160, 167, 157, 154, 159, 122, 1…
    $ adverse_event <chr> "No", "No", "No", "Yes", "No", "No", "No", "No", "Yes", …

# Wrap-Up

Before you leave, check that you can:

- Load the `tidyverse` package without an error.
- Identify the four main panes in RStudio.
- Run basic R commands and create objects using `<-`.
- Run R code chunks in a Quarto document.
- Render a Quarto document to Markdown (`.md`).
- Import `bp_trial.csv` using `read_csv()` and locate `bp` in the
  Environment pane.
- View the dataset from the Environment pane and explore it using
  `glimpse()`.
