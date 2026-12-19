# PHAR305 R Tutorials

Please have R and RStudio installed **before the start of the PHAR 305 R tutorials**.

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

**Older Mac?** The current version of R needs **macOS 14 (Sonoma) or newer** on Apple Silicon Macs, and **macOS 11 (Big Sur) or newer** on Intel Macs. If your Mac is older, see [Section 1c](#1c-if-your-mac-is-running-an-older-version-of-macos).

### 1b. Install RStudio

After installing R, download RStudio Desktop from the [Posit RStudio](https://posit.co/download/rstudio-desktop/) download page.

Under **Direct Downloads (Open Source)**:

1.  **Find the macOS row and click the `.dmg` download link.**

    ![RStudio download table with the macOS row highlighted](Images/Mac%20R%20Studio%20screenshot.png)

2.  Open the downloaded `.dmg` file and drag RStudio into your Applications folder.
3.  Open RStudio from your Applications folder to confirm that it launches successfully.

**Older Mac?** The current version of RStudio needs **macOS 14 (Sonoma) or newer**. If your Mac is older, see [Section 1c](#1c-if-your-mac-is-running-an-older-version-of-macos).

### 1c. If Your Mac Is Running an Older Version of macOS

To check your macOS version, click the **Apple menu** → **About This Mac**. The version is shown near the top (for example, **macOS Sonoma 14.5**).

The current versions of R and RStudio need:

|             | Apple Silicon Mac | Intel Mac         |
|-------------|-------------------|-------------------|
| **R**       | macOS 14 or newer | macOS 11 or newer |
| **RStudio** | macOS 14 or newer | macOS 14 or newer |

If your Mac is older than this, use the **first** option below that works for you:

1.  **Update macOS (recommended).** Go to **Apple menu** → **System Settings** → **General** → **Software Update**. Updating is free. If your Mac can update to macOS 14 or newer, do this and then follow Sections 1a and 1b as normal.
2.  **If you cannot update and have macOS 12 (Monterey) or 13 (Ventura),** install older versions of R and RStudio:
    -   **R (Apple Silicon only):** Go to the [CRAN older R builds for Apple Silicon](https://cran.r-project.org/bin/macosx/big-sur-arm64/base/) page and download the newest file named **`R-4.5.x-arm64.pkg`**. Intel Macs can use the normal R download from Section 1a.
    -   **RStudio:** Download an older version from the [RStudio Builds](https://dailies.rstudio.com/rstudio/) page. Use **RStudio 2025.09.1** for macOS 13, or **RStudio 2024.09.1** for macOS 12. Posit's [compatibility table](https://docs.posit.co/supported-versions/rstudio.html) lists the matching version for each macOS release.
3.  **If you have macOS 11 or older, or the steps above do not work,** use Posit Cloud instead. See [Section 3](#3-alternative-posit-cloud-no-installation).

Next, go to [Section 4](#4-installing-and-loading-r-packages-all-users) to install the required R packages.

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

**Older version of Windows?** Posit lists **Windows 11** as the supported version for RStudio. If you have an older version of Windows, see [Section 2c](#2c-if-your-computer-is-running-an-older-version-of-windows).

### 2c. If Your Computer Is Running an Older Version of Windows

To check your Windows version, click **Start** → **Settings** → **System** → **About**. Look for **Edition** under **Windows specifications** (for example, **Windows 11 Home**).

-   **Windows 11:** No changes needed. Follow Sections 2a and 2b as normal.
-   **Windows 10:** R works on Windows 10. Try installing the current version of RStudio first, because it may still work. If RStudio will not install or open:
    1.  **Update to Windows 11 (recommended)** if your computer is eligible. Go to **Start** → **Settings** → **Windows Update**. The upgrade is free.
    2.  If you cannot update, use Posit Cloud (see [Section 3](#3-alternative-posit-cloud-no-installation)).
-   **Windows 8.1 or older:** R and RStudio no longer support these versions of Windows. Use Posit Cloud instead (see [Section 3](#3-alternative-posit-cloud-no-installation)).

Next, go to [Section 4](#4-installing-and-loading-r-packages-all-users) to install the required R packages.

## 3. Alternative: Posit Cloud (No Installation)

[Posit Cloud](https://posit.cloud/) runs RStudio in your web browser, so you can start working **immediately** without installing anything. It is a good way to get started quickly, or a backup if your computer cannot run R and RStudio. However, **installing R and RStudio on your own computer (Sections 1–2) is the recommended option** for this course.

1.  Create a free account at [posit.cloud](https://posit.cloud/).
2.  Click **New Project** → **New RStudio Project**.
3.  Continue from [Section 4](#4-installing-and-loading-r-packages-all-users) as normal. Each Posit Cloud project is separate, so you need to install the packages again in every new project.

### 3a. Free Plan Limit: 25 Compute Hours per Month

The free plan includes only **25 compute hours per month**. If you use them up, you cannot open your projects until the next month starts.

Compute hours are counted for the whole time a project is open, even if you are not running any code, so with the default settings 1 hour open uses 1 compute hour. **Close the project when you are finished** rather than leaving it open in a browser tab.

### 3b. Getting Files into Posit Cloud

Posit Cloud runs on a remote server, so it cannot see files on your computer. To get tutorial files and datasets into your project:

-   **Upload from your computer:** In the **Files** pane, click **Upload** and choose the file. To upload several files at once, you can put them in a `.zip` file first. It will be extracted automatically.
-   **From the internet:** Read a dataset directly from its web address, for example `read_csv("https://.../data.csv")`.
-   **From a GitHub repository:** Click **New Project** → **New Project from Git Repository** and paste the repository URL, for example `https://github.com/KateJohnson/PHAR305_Rtutorials`. This copies all of the tutorial files into a new project.

To keep a local copy of your work, select the files in the **Files** pane and click **More** → **Export** to download them.

## 4. Installing and Loading R Packages (All Users)

### 4a. Where to Type R Code

Open **RStudio**. The **Console** pane is on the left side of the window (bottom-left if you have a script open). It shows a `>` prompt. To run a line of code, click in the Console, paste or type the code, and press **Enter**.

![RStudio window with four labelled panes: Script Editor (top-left), Environment (top-right), Console with the > prompt (bottom-left), and Files / Plots / Packages (bottom-right)](Images/RStudio_Console.png)

### 4b. Check Your R Version

Paste this into the Console and press **Enter**:

``` r
R.version.string
```

You should see `R version 4.4.0` or newer. If your version is older, reinstall R using the instructions above.

### 4c. Install R Packages

Install these packages before the first tutorial:

``` r
install.packages(c("tidyverse", "rmarkdown", "knitr"))
```

-   **tidyverse** is used in every tutorial.
-   **rmarkdown** and **knitr** let RStudio run and render Quarto documents (`.qmd` files; see [Section 6a](#6a-quarto-documents-qmd)).

Some tutorials also use other packages. These are listed at the **top of each tutorial file**. Install them the same way. For example, if a tutorial needs the `broom` package:

``` r
install.packages("broom")
```

You only need to install each package **once** on your computer.

-   You need an internet connection. The installation can take **5–10 minutes**, so let it finish. You can start typing again when the `>` prompt reappears at the bottom of the Console.
-   If you are asked **"Would you like to use a personal library instead?"**, type `yes` and press **Enter**.
-   If you are asked **"Do you want to install from sources the packages which need compilation?"**, type `no` and press **Enter**.
-   Red text during installation is usually just progress information, **not** an error.

### 4d. Load the Packages

Packages must be loaded at the beginning of **each** R session. Each tutorial file starts with the `library()` lines it needs, for example:

``` r
# Load required packages
library(tidyverse)
library(broom)
```

-   You only need to install a package once, but you need to load it each time you start a new R session.
-   When you load `tidyverse`, it prints a list of attached packages and a **"Conflicts"** section. **This is normal** and means it loaded successfully.
-   If loading failed, you will see a message like `Error in library(tidyverse) : there is no package called 'tidyverse'`. If so, see [Troubleshooting 7b](#7b-problems-installing-or-loading-r-packages).

## 5. Downloading the Tutorial Files

1.  Go to this repository: <https://github.com/KateJohnson/PHAR305_Rtutorials>
2.  Click the green **Code** button at the top right, then click **Download ZIP**. This downloads a copy of all the tutorial files.
3.  Unzip the downloaded file:
    -   **Mac:** Double-click the `.zip` file in your **Downloads** folder.
    -   **Windows:** Right-click the `.zip` file and choose **Extract All**. R cannot read files that are still inside a ZIP folder.

    The unzipped folder is called **`PHAR305_Rtutorials-main`**.
4.  Move the whole unzipped folder out of **Downloads** to where you keep your class materials (for example, a PHAR 305 folder in Documents).
5.  Open the folder and double-click **`PHAR305_Rtutorials.Rproj`**. This opens RStudio with the tutorial folder ready to use.
6.  In the RStudio **Files** pane, open the folder for the tutorial you are working on (for example, `Tutorial1_Intro`) and click the `.qmd` file to open it.

Keep each tutorial's `.qmd` file in its own folder, next to its `data` folder. The tutorial code looks for the data in that `data` folder.

**Using Posit Cloud?** See [Section 3b](#3b-getting-files-into-posit-cloud) instead.

## 6. File Types Used in the Tutorials

The tutorial files will use one or both of these file types. You can open either type in RStudio with **File** → **Open File**, or by clicking the file in the **Files** pane.

### 6a. Quarto Documents (`.qmd`)

A Quarto document combines **written text** and **R code** in one file. It is useful for tutorials because the instructions, code and results appear together.

-   The R code is inside **code chunks**, which are grey boxes that start with ```` ```{r} ```` and end with ```` ``` ````. Everything outside a chunk is ordinary text.
-   To run a whole chunk, click the green **▶ (Run Current Chunk)** button at the top-right of the chunk. The results appear directly below the chunk.
-   To run a single line, click on that line and press **Ctrl + Enter** (Windows) or **Cmd + Return** (Mac).
-   To turn the whole document into a formatted Markdown file (`.md`) with your code and results, click **Render** at the top of the editor.
-   The **Source** and **Visual** buttons at the top-left of the editor switch between viewing the raw file and a formatted, word-processor-style view. Either view is fine to use.

Quarto is included with RStudio, so you do not need to install it separately. It also needs the `rmarkdown` and `knitr` packages, which you installed in [Section 4c](#4c-install-r-packages). If RStudio asks to install them, click **Yes**.

### 6b. R Scripts (`.R`)

An R script contains **only R code**. Any notes in the file are written as comments, which start with `#` and are ignored when the code runs.

-   To run a single line, click on that line and press **Ctrl + Enter** (Windows) or **Cmd + Return** (Mac).
-   To run the whole script, click **Source** at the top of the editor.
-   Results appear in the **Console**, and any plots appear in the **Plots** pane.

### 6c. Other Files You May See

-   **`.csv`:** a data file (a spreadsheet saved as plain text). You load these into R with code; you do not need to open them yourself.
-   **`.Rproj`:** an RStudio project file. Double-clicking it opens RStudio with the project folder set as the working folder, which helps R find the tutorial's data files.
-   **`.md`:** the Markdown file created when you render a Quarto document. It displays as a formatted page on GitHub.

## 7. Troubleshooting

For more detailed installation and troubleshooting instructions, see the [Posit RStudio Troubleshooting Guide](https://support.posit.co/hc/en-us/articles/200488498-Troubleshooting-Guide-Using-the-RStudio-IDE)

### 7a. RStudio Will Not Start

If RStudio fails to open or cannot detect R:

1.  Confirm that R is installed on your computer. **Install R before RStudio.**
2.  Check that you downloaded the correct RStudio version for your operating system.
3.  **Mac users:** Check that you installed the correct R file for your processor (Apple Silicon `arm64` or Intel `x86_64`). See [Section 1a](#1a-install-r).
4.  **Windows users:** Hold `Ctrl` while opening RStudio to select an installed version of R.
5.  Restart RStudio and try again.

### 7b. Problems Installing or Loading R Packages

If you cannot install a package such as `tidyverse`:

1.  Confirm that the package name is spelled correctly. Package names are case-sensitive.
2.  Check your R version with `R.version.string` (see [Section 4b](#4b-check-your-r-version)). If it is older than 4.4.0, download and install the latest version of R from CRAN, then try again.
3.  Restart RStudio and try installing the required packages again using the instructions in [Section 4c](#4c-install-r-packages).
4.  **Windows users:** Installation can fail if your Windows username contains **spaces or non-English characters**, or if your Documents folder is synced to **OneDrive**. If you see errors mentioning file paths or "lib is not writable", follow the fix in the [UBC MDS Installation Guide (Windows)](https://ubc-mds.github.io/resources_pages/install_ds_stack_windows/#r-rtools-and-rstudio), or ask a TA for help.

### 7c. Dataset or File Not Found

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

### 7d. R Code Is Not Working

If your R code produces an error or does not run as expected:

1.  Check for spelling mistakes, missing brackets, or incorrect variable names.
2.  Confirm that you have run the `library()` lines at the top of the tutorial file, for example:

``` r
library(tidyverse)
```

3.  Read the error message displayed in the **Console** to help identify the problem.
