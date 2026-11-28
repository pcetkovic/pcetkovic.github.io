# Lokale Vorschau: Rscript preview.R  (oder in RStudio "Source")
# Danach im Browser http://127.0.0.1:4321 öffnen.
repos <- c("https://ropensci.r-universe.dev", "https://cloud.r-project.org")
if (!requireNamespace("babelquarto", quietly = TRUE)) install.packages("babelquarto", repos = repos)
if (!requireNamespace("servr", quietly = TRUE)) install.packages("servr", repos = repos)

# UTF-8 sicherstellen: Wurde in derselben R-Sitzung vorher z. B.
# Sys.setlocale("LC_ALL", "English") ausgeführt, gehen kyrillische Texte
# (sr) verloren und das Rendern bricht mit "text: ~" ab.
invisible(Sys.setlocale("LC_ALL", ""))
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  stop("R läuft nicht mit UTF-8. Bitte R neu starten (Session > Restart R) und preview.R erneut ausführen (benötigt R >= 4.2).")
}

Sys.unsetenv("BABELQUARTO_CI_URL")
# Sprachseiten aller Tracker-Grafiken (ILMw, OeNBm, NBSm, ...) aus den Vorlagen erzeugen
for (f in Sys.glob(c("tracker/*/build_pages.R", "outlook/*/build_pages.R"))) source(f, encoding = "UTF-8")

babelquarto::render_website(".")
# Läuft noch ein Server aus einer früheren Vorschau, zuerst beenden
try(servr::daemon_stop(), silent = TRUE)
servr::httd("docs", port = 4321, browser = TRUE)
