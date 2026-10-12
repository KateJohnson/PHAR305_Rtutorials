---
editor_options: 
  markdown: 
    wrap: 72
---

# PHAR305-27-_FinalProject

Please have R, RStudio, and the required R packages installed **before the start of the PHAR 305 R tutorial**.

For more detailed installation and troubleshooting instructions, see the UBC MDS installation guides:

- **Mac users:** [UBC MDS Installation Guide (macOS)](https://ubc-mds.github.io/resources_pages/install_ds_stack_mac/#r-xquartz-and-rstudio)
- **Windows users:** [UBC MDS Installation Guide (Windows)](https://ubc-mds.github.io/resources_pages/install_ds_stack_windows/#r-rtools-and-rstudio)

## 1. Installation (Mac)

## 1a. Install R

Download and install R from [CRAN](https://cran.r-project.org/).

## 1b. Install RStudio

After installing R, download RStudio Desktop from the [Posit
RStudio](https://posit.co/download/rstudio-desktop/) download page.

Select the installer appropriate for your operating system and complete
the installation using the default settings.

Once installed, open RStudio to confirm that it launches successfully.

<img src="https://github.com/user-attachments/assets/964264d0-12cc-4f07-8853-307994bb6de0" alt="Screenshot 2026-09-25 at 11 25 01" width="1470" height="956"/>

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

Download and install R for Windows from [CRAN](https://cran.r-project.org/bin/windows/base/).

## 2b. Install RStudio

After installing R, download RStudio Desktop from the [Posit RStudio](https://posit.co/download/rstudio-desktop/) download page.

Select the **Windows installer (.exe)** and complete the installation using the default settings.

Once installed, open RStudio to confirm that it launches successfully.

## 2c. Installing and Loading R Packages

Install the required packages once:

```r
install.packages(c("tidyverse", "broom", "knitr"))
```

Then load them at the beginning of each R session:

```r
# Load required packages
library(tidyverse)
library(broom)
library(knitr)
```

- You only need to install a package once, but you need to load it each time you start a new R session.

## 3. Troubleshooting

### 1. Package not installed

If R says that a package is missing, install it first:

``` r
install.packages("package_name")
```

Then load it using:

``` r
library(package_name)
```

### 2. "Object not found"

Check that: - the dataset or object has already been created - the
variable name is spelled correctly - the earlier code chunks have been
run

You can check the variable names using:

``` r
names(data)
```

### 3. Dataset or file not found

Check that: - the file is saved in the correct project folder - the file
name matches the name used in your code - you are not using an outdated
file path from another computer or folder

### 4. R Markdown will not knit

Try: - restarting R using `Session > Restart R` - running the document
again from the beginning - checking that all required packages are
loaded in the `.Rmd` file - checking that all datasets are loaded within
the `.Rmd` file - reading the error message to identify the code chunk
where knitting stopped

## 2. Rename and Knit the Final Project

Before submitting, rename your R Markdown file using the following
format: `lastname_firstname_PHAR305_finalproject.Rmd`

Then, after completing your coding and interpretation:
<img src="https://github.com/user-attachments/assets/6e960dea-d744-4f18-9d33-c05d87efc6a3" alt="Screenshot 2026-09-25 at 11 55 45" width="986" height="266"/>

1.  Click **Knit** at the top of RStudio
2.  Select **Knit to HTML**
3.  Confirm that the `.html` file is created successfully
