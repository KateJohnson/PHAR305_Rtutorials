# PHAR305 R Tutorials

Please have R, RStudio installed **before the start of the PHAR 305 R tutorials**.

You need to install **two** programs:

-   **R** is the programming language that does the calculations.
-   **RStudio** (made by a company called **Posit**) is the app you will actually use to write and run R code.

Install R first, then RStudio. After that, you only ever need to open **RStudio**. It finds and uses R automatically, so you do not need to open the separate R program.

For more detailed installation and troubleshooting instructions, see the UBC MDS installation guides:

-   **Mac users:** [UBC MDS Installation Guide (macOS)](https://ubc-mds.github.io/resources_pages/install_ds_stack_mac/#r-xquartz-and-rstudio)
-   **Windows users:** [UBC MDS Installation Guide (Windows)](https://ubc-mds.github.io/resources_pages/install_ds_stack_windows/#r-rtools-and-rstudio)

## 1. Installation (Mac)

### 1a. Install R

1.  First, check which type of processor your Mac has. Click the **Apple menu** (top-left corner) → **About This Mac**.
    -   If it says **Chip: Apple M1, M2, M3, M4** (or similar), you have an **Apple Silicon** Mac.
    -   If it says **Processor: Intel**, you have an **Intel** Mac.
2.  Go to the [CRAN R for macOS](https://cran.r-project.org/bin/macosx/) download page.
3.  Download the latest version of R that matches your Mac:
    -   **Apple Silicon:** the file ending in **`-arm64.pkg`**
    -   **Intel:** the file ending in **`-x86_64.pkg`**

    ![CRAN download links for R on Mac: the arm64 file for Apple Silicon Macs and the x86_64 file for Intel Macs](Images/R_Mac_install.png)

4.  Open the downloaded `.pkg` file and follow the installation instructions using the default settings.

### 1b. Install RStudio

After installing R, download RStudio Desktop from the [Posit RStudio](https://posit.co/download/rstudio-desktop/) download page.

Under **Direct Downloads (Open Source)**:

1.  **Find the macOS row and click the `.dmg` download link.**

    ![RStudio download table with the macOS row highlighted](Images/Mac%20R%20Studio%20screenshot.png)

2.  Open the downloaded `.dmg` file and drag RStudio into your Applications folder.
3.  Open RStudio from your Applications folder to confirm that it launches successfully.

Next, go to [Section 3](#3-installing-and-loading-r-packages-all-users) to install the required R packages.

## 2. Installation (Windows)

### 2a. Install R

1.  Go to the [CRAN R for Windows](https://cran.r-project.org/bin/windows/base/) download page.
2.  Click **Download R-4.x.x for Windows**. The exact version number will differ.
3.  Open the downloaded `.exe` file and follow the installation instructions using the default settings.

You do **not** need to install Rtools for this course.

### 2b. Install RStudio

After installing R, download RStudio Desktop from the [Posit RStudio](https://posit.co/download/rstudio-desktop/) download page.

Under **Direct Downloads (Open Source)**:

1.  **Find the Windows row and click the `.exe` download link.**

    ![RStudio download table with the Windows 11 .exe row highlighted](Images/Window%20R%20Studio%20screenshot.png)

2.  Open the downloaded `.exe` file and follow the installation instructions using the default settings.
3.  Open RStudio from the Start menu to confirm that it launches successfully.

Next, go to [Section 3](#3-installing-and-loading-r-packages-all-users) to install the required R packages.

## 3. Installing and Loading R Packages (All Users)

### 3a. Where to Type R Code

Open **RStudio**. The **Console** pane is on the left side of the window (bottom-left if you have a script open). It shows a `>` prompt. To run a line of code, click in the Console, paste or type the code, and press **Enter**.

### 3b. Check Your R Version

Paste this into the Console and press **Enter**:

``` r
R.version.string
```

You should see `R version 4.4.0` or newer. If your version is older, reinstall R using the instructions above.

### 3c. Install the Required Packages

Install the required packages **once**:

``` r
install.packages(c("tidyverse", "broom", "knitr", "rmarkdown"))
```

-   You need an internet connection. The installation can take **5–10 minutes**, so let it finish. You can start typing again when the `>` prompt reappears at the bottom of the Console.
-   If you are asked **"Would you like to use a personal library instead?"**, type `yes` and press **Enter**.
-   If you are asked **"Do you want to install from sources the packages which need compilation?"**, type `no` and press **Enter**.
-   Red text during installation is usually just progress information, **not** an error.

### 3d. Load the Packages

Load the packages at the beginning of **each** R session:

``` r
# Load required packages
library(tidyverse)
library(broom)
library(knitr)
```

-   You only need to install a package once, but you need to load it each time you start a new R session.
-   When you load `tidyverse`, it prints a list of attached packages and a **"Conflicts"** section. **This is normal** and means it loaded successfully.
-   If loading failed, you will see a message like `Error in library(tidyverse) : there is no package called 'tidyverse'`. If so, see [Troubleshooting 4b](#4b-problems-installing-or-loading-r-packages).

## 4. Troubleshooting

For more detailed installation and troubleshooting instructions, see the [Posit RStudio Troubleshooting Guide](https://support.posit.co/hc/en-us/articles/200488498-Troubleshooting-Guide-Using-the-RStudio-IDE)

### 4a. RStudio Will Not Start

If RStudio fails to open or cannot detect R:

1.  Confirm that R is installed on your computer. **Install R before RStudio.**
2.  Check that you downloaded the correct RStudio version for your operating system.
3.  **Mac users:** Check that you installed the correct R file for your processor (Apple Silicon `arm64` or Intel `x86_64`). See [Section 1a](#1a-install-r).
4.  **Windows users:** Hold `Ctrl` while opening RStudio to select an installed version of R.
5.  Restart RStudio and try again.

### 4b. Problems Installing or Loading R Packages

If you cannot install packages such as `tidyverse`, `broom`, or `knitr`:

1.  Confirm that the package name is spelled correctly. Package names are case-sensitive.
2.  Check your R version with `R.version.string` (see [Section 3b](#3b-check-your-r-version)). If it is older than 4.4.0, download and install the latest version of R from CRAN, then try again.
3.  Restart RStudio and try installing the required packages again using the instructions in [Section 3c](#3c-install-the-required-packages).
4.  **Windows users:** Installation can fail if your Windows username contains **spaces or non-English characters**, or if your Documents folder is synced to **OneDrive**. If you see errors mentioning file paths or "lib is not writable", follow the fix in the [UBC MDS Installation Guide (Windows)](https://ubc-mds.github.io/resources_pages/install_ds_stack_windows/#r-rtools-and-rstudio), or ask a TA for help.

### 4c. Dataset or File Not Found

If R cannot locate your dataset or project files:

1.  Confirm that the file is saved in the correct project folder.
2.  Check that the file name and extension (`.csv`) match the name used in your code.
3.  Make sure the file path in your code points to the correct location.
4.  **Windows users:** If you downloaded the files as a `.zip`, right-click it and choose **Extract All** first. R cannot read files that are still inside a ZIP folder.

If the problem continues, you can use:

``` r
getwd()       # Shows the folder R is currently working in
list.files()  # Shows the files in that folder
```

### 4d. R Code Is Not Working

If your R code produces an error or does not run as expected:

1.  Check for spelling mistakes, missing brackets, or incorrect variable names.
2.  Confirm that the required packages have been loaded:

``` r
library(tidyverse)
library(broom)
library(knitr)
```

3.  Read the error message displayed in the **Console** to help identify the problem.
