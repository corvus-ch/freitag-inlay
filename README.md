# Notebook inlays

[![CC BY-SA 4.0][cc-by-sa-shield]][cc-by-sa]

Custom inlays inspired by the [Freitag F26 Agenda][f26].

## Available inlays

* Dotted: 5 mm dotted
* Gridded: a rectangular gridded pattern similar to the one of the [Freitag F27 Refill][f27]
* SOTA log: An amateur radio logbook for Summits on the Air.
* Band plan: An amateur radio band plan aimed for Swiss operators.

All inlays are available in **A5**, **A6**, and the special format used for the
[Freitag F26 Agenda][f26]. Some documents are also usable as laminated field
cards. Those are also available in A7. All formats support English and German.

Download ready to use PDFs from [this projects release page][releases].

## How to use?

You will need:

* A printer for A4 sized paper
* A way to cut paper on straight lines
* A PDF from this repository with the `-booklet` suffix
* For binder inlays, a [Freitag F26 Agenda][f26] or suitable A5 or A6 binder
  and an [Atoma][puncher] or regular puncher

1. Print double-sided at actual size (100%).
   Use short-edge binding in your printer settings.

   Start printing on page 2 to skip the title page.

   If your printer does not support double-sided printing, you can do it manually.
   First, print all odd pages.
   Then flip the paper and put them back in to your printer.
   You need to experiment with how you have to do the flip.
   Finally, print the even pages.

2. Now cut the printouts along the cut lines.
   Think before you start cutting.
   If done in the wrong order, you cut away cut lines you need for a later cut.

3. For A7 field cards, laminate the individual cards after cutting.
   For binder inlays, stack the sheets in the right order and orientation,
   punch them and put them in your binder.

## Building from source

### Prerequisites

* Git, GNU Make and [latexmk][latexmk]
* A TeX Live installation including German language support and the extra fonts
* [pdfjam][pdfjam] for the `-booklet` PDFs

On Debian, install everything with:

```sh
sudo apt install git make latexmk \
  texlive-latex-extra texlive-plain-generic \
  texlive-lang-german texlive-fonts-extra texlive-extra-utils
```
### Build

The documents are stamped with the git revision they were built from.
After cloning, generate that information from the project root:

```sh
sh update-git-info.sh
```

Without it, the build fails with `Undefined control sequence` at `\THEDAY`.

The stamp does not update by itself. Either run the script again after new
commits, or install it as a git hook:

```sh
for hook in post-commit post-checkout post-merge; do
  install -m 755 update-git-info.sh ".git/hooks/$hook"
done
```

`make` does not notice a changed stamp. Use `make -B` to rebuild documents that
are otherwise up to date.

This work is licensed under a
[Creative Commons Attribution-ShareAlike 4.0 International License][cc-by-sa].

[![CC BY-SA 4.0][cc-by-sa-image]][cc-by-sa]

[cc-by-sa]: http://creativecommons.org/licenses/by-sa/4.0/
[cc-by-sa-image]: https://licensebuttons.net/l/by-sa/4.0/88x31.png
[cc-by-sa-shield]: https://img.shields.io/badge/License-CC%20BY--SA%204.0-lightgrey.svg
[f26]: https://www.freitag.ch/de/f26
[f27]: https://www.freitag.ch/de/f27r
[puncher]: https://atoma.be/en/product/atoma-puncher/
[releases]: https://codeberg.org/corvus-ch/freitag-inlay/releases
[latexmk]: https://ctan.org/pkg/latexmk
[pdfjam]: https://github.com/pdfjam/pdfjam
