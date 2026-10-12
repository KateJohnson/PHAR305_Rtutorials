---
editor_options: 
  markdown: 
    wrap: 72
---

# PHAR305-27-\_FinalProject

Please have R, RStudio, and the required R packages installed **before
the start of the PHAR 305 R tutorial**.

For more detailed installation and troubleshooting instructions, see the
UBC MDS installation guides:

-   **Mac users:** [UBC MDS Installation Guide
    (macOS)](https://ubc-mds.github.io/resources_pages/install_ds_stack_mac/#r-xquartz-and-rstudio)
-   **Windows users:** [UBC MDS Installation Guide
    (Windows)](https://ubc-mds.github.io/resources_pages/install_ds_stack_windows/#r-rtools-and-rstudio)

## 1. Installation (Mac)

## 1a. Install R

Download and install R from [CRAN](https://cran.r-project.org/).

## 1b. Install RStudio

After installing R, download RStudio Desktop from the [Posit
RStudio](https://posit.co/download/rstudio-desktop/) download page.

Under **Direct Downloads (Open Source)**:

1.  **Find macOS 14+ and click the `.dmg` download link.**
2.  Open the downloaded `.dmg` file and drag RStudio into your
    Applications folder.
3.  Open RStudio to confirm that it launches successfully.

![Mac RStudio Screenshot](images/Mac%20R%20Studio%20screenshot.png)

## 1c. Installing and Loading R Packages

Install the required packages once:

``` r
install.packages(c("tidyverse", "broom", "knitr"))
```

Then load them at the beginning of each R session:

``` r
# Load required packages
library(tidyverse)
library(broom)
library(knitr)
```

-   You only need to install a package once, but you need to load it
    each time you start a new R session.

## 2. Installation (Windows)

## 2a. Install R

Download and install R for Windows from
[CRAN](https://cran.r-project.org/bin/windows/base/).

## 2b. Install RStudio

After installing R, download RStudio Desktop from the [Posit
RStudio](https://posit.co/download/rstudio-desktop/) download page.

Under **Direct Downloads (Open Source)**:

1.  **Find Windows 11 and click the `.exe` download link.**
2.  Open the downloaded `.exe` file and follow the installation
    instructions using the default settings.
3.  Open RStudio to confirm that it launches successfully.

![Windows RStudio
Screenshot](images/Window%20R%20Studio%20screenshot.png)

## 2c. Installing and Loading R Packages

Install the required packages once:

``` r
install.packages(c("tidyverse", "broom", "knitr"))
```

Then load them at the beginning of each R session:

``` r
# Load required packages
library(tidyverse)
library(broom)
library(knitr)
```

-   You only need to install a package once, but you need to load it
    each time you start a new R session.

## 3. Troubleshooting

For more detailed installation and troubleshooting instructions, see the
[Posit RStudio Troubleshooting
Guide](https://support.posit.co/hc/en-us/articles/200488498-Troubleshooting-Guide-Using-the-RStudio-IDE)

### 3a. RStudio Will Not Start

If RStudio fails to open or cannot detect R:

1.  Confirm that R is installed on your computer.
2.  Check that you downloaded the correct RStudio version for your
    operating system.
3.  **Windows users:** Hold `Ctrl` while opening RStudio to select an
    installed version of R.
4.  Restart RStudio and try again.

### 3b. Problems Installing or Loading R Packages

If you cannot install packages such as `tidyverse`, `broom`, or `knitr`:

1.  Confirm that the package name is spelled correctly.
2.  Make sure your R version is compatible with the package.
3.  Restart RStudio and try installing the required packages again using
    the instructions in the Installation section.

### 3c. Dataset or File Not Found

If R cannot locate your dataset or project files:

1.  Confirm that the file is saved in the correct project folder.
2.  Check that the file name and extension (`.csv`) match the name used
    in your code.
3.  Make sure the file path in your code points to the correct location.

If the problem continues, you can use:

``` r
getwd()       # Shows the folder R is currently working in
list.files()  # Shows the files in that folder
```

### 3d. R Code Is Not Working

If your R code produces an error or does not run as expected:

1.  Check for spelling mistakes, missing brackets, or incorrect variable
    names.
2.  Confirm that the required packages have been loaded:

``` r
library(tidyverse)
library(broom)
library(knitr)
```

3.  Read the error message displayed in the **Console** to help identify
    the problem.

## 4. Rename and Knit the Final Project

Before submitting, rename your R Markdown file using the following
format: `lastname_firstname_PHAR305_finalproject.Rmd`

After completing your R code and written interpretations:

1.  Click **Knit** at the top of RStudio.
2.  Select **Knit to HTML**.
3.  Confirm that the `.html` file is generated successfully.
4.  Open the HTML file and check that your code, results, figures, and
    interpretations appear correctly.

![Knit RStudio Screenshot](Images/Knit%20R%20Studio%20screenshot.png)
