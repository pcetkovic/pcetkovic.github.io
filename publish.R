# Für die Veröffentlichung rendern: Rscript publish.R
# Danach den Ordner docs/ committen und pushen.
# Die URL muss mit site-url in _quarto.yml übereinstimmen.

# UTF-8 sicherstellen, sonst gehen die kyrillischen Navbar-Texte (sr) verloren
invisible(Sys.setlocale("LC_ALL", ""))
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  stop("R läuft nicht mit UTF-8. Bitte R neu starten und publish.R erneut ausführen.")
}

# Sprachseiten aller Tracker-Grafiken (ILMw, OeNBm, NBSm, ...) aus den Vorlagen erzeugen
for (f in Sys.glob("tracker/*/build_pages.R")) source(f, encoding = "UTF-8")

Sys.setenv(BABELQUARTO_CI_URL = "https://koentraire.at/")
babelquarto::render_website(".")
file.create("docs/.nojekyll")   # verhindert, dass GitHub Pages Jekyll verwendet
message("Fertig. Jetzt docs/ committen und pushen.")
