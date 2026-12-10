# How to run Expenser on your PC

Expenser is a Java expense tracker with two parts that use the same database:

- **Desktop app** - a window where you add, delete and filter expenses and set a monthly budget.
- **Web dashboard** - a page in your browser that shows charts and lets you add expenses.

**Login for both:** username `admin`, password `pass123`

## 1. What you need

- A Windows PC
- **Java 17 or newer** (a JDK or a JRE both work)

Check whether Java is installed. Open **Command Prompt** (press Start, type `cmd`, press Enter) and run:

    java -version

If it prints a version number of 17 or higher (17, 21, 25...), you're ready. If you get "not recognized" or an older version, install Java first:

1. Go to https://adoptium.net and download **Temurin 17** (or newer) for Windows, the `.msi` installer.
2. During install, turn on **"Add to PATH"** (or "Set JAVA_HOME variable").
3. Close and reopen Command Prompt, then run `java -version` again.

## 2. Unpack the project

1. Right-click `Expenser.zip` and choose **Extract All...**
2. Open the extracted `Expenser` folder. You should see `lib`, `src`, `web`, `out` and several `.bat` files.

Don't run the project from inside the zip - extract it first.

## 3. Run the desktop app

Double-click **`run.bat`**.

A login window appears. Sign in with `admin` / `pass123` (3 wrong tries close the app). Then:

- Fill in amount, category, date and an optional note, and click **Add**.
- Pick a month on the right to filter and see category totals.
- Type a monthly budget and click **Save budget**. The summary turns red when you're over.
- Select a row and click **Delete selected expense** to remove it.

## 4. Run the web dashboard

1. Double-click **`run-web.bat`**. A black window opens and your browser opens to the dashboard.
   If the browser doesn't open, go to **http://localhost:8765** yourself.
2. Sign in with `admin` / `pass123`.
3. Use the form at the top of the Expenses list to add an expense. It appears in the chart and table straight away.
4. Pick a month under **Period** to see one month, or **All time**.

**Keep the black window open** while you use the dashboard. Closing it (or pressing Ctrl+C in it) stops the dashboard.

The dashboard only opens on the same computer. Other devices on the network can't reach it.

Both parts save to a file called `expenser.db` in the project folder, which is created the first time you run either one. Expenses added in the desktop app show up on the dashboard after you refresh the page, and the other way round. To start fresh, close everything and delete `expenser.db`.

## 5. If something goes wrong

| Problem | Fix |
|---|---|
| `'java' is not recognized` | Java isn't installed, or isn't on PATH. Install it (step 1), then open a new Command Prompt. |
| Window flashes and closes | Open Command Prompt in the project folder and run `run.bat` from there to read the error message. |
| `UnsupportedClassVersionError` | The Java is older than 17. Install Java 17 or newer. |
| `Address already in use` / dashboard won't start | Port 8765 is taken, usually because the dashboard is already running in another window. Close the other window and try again. |
| Browser shows an nginx or "502" page | You're on the wrong address. Use exactly `http://localhost:8765` (not 8080). |
| Login says it's incorrect | Username is `admin`, password is `pass123`, typed exactly, with no spaces. |
| Page looks old or broken | Press **Ctrl+F5** to reload it fresh. |
| You edited the code | Double-click `build.bat` to recompile (needs a **JDK**, not just a JRE), then run again. |

## What's in the folder

| Path | What it is |
|---|---|
| `run.bat` | Starts the desktop app |
| `run-web.bat` | Starts the web dashboard |
| `build.bat` | Recompiles the code (only needed if you change it) |
| `src/expenser/` | Java source code |
| `web/` | The dashboard page (HTML, CSS, JavaScript) |
| `lib/` | SQLite database driver (needed to run) |
| `out/` | Compiled program (already built for you) |
| `expenser.db` | Your data (appears after the first run) |
