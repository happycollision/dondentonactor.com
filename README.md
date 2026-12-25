# DonDentonActor.com

The site is plain HTML, CSS, and a little JavaScript in `site/`, with no framework. Netlify publishes `site/`
exactly as committed: push to `master` and it goes live.

## Editing

Edit the files in `site/` directly. Each page is `site/<page>/index.html`, and `site/style.css` styles them
all. Dark mode follows the visitor's system setting: the `prefers-color-scheme: dark` block near the end of
`site/style.css` swaps the color variables at the top of the file, so give new colors a variable there.

The head tags, header, and footer that every page shares live in `partials/`. In the pages they sit between
`<!--begin-include "…" -->` and `<!--end-include-->` comments, so don't edit them there. Edit the partial,
then run:

```
./build.sh
```

It copies the partials into every page and remakes the résumé PDF (see below), and you commit the result.
`build.sh` uses `hxincl` from html-xml-utils and WeasyPrint (`brew install html-xml-utils weasyprint`). hxincl rewrites each page in a normalized form (for example
`download` becomes `download="…"`), so give attributes explicit values, and keep `<` out of inline
`<script>` tags.

The home page has its own header (the big name and nav), so it includes only the head and footer. The nav
highlights the current page from the `data-page` attribute on each page's `<body>`.

## Photos

`scripts/web-image.sh <original> site/img/shows/<Name>` makes a 1600px copy and an 800px `-sm` copy
(`brew install imagemagick`). Then copy a `<figure>` in `site/pictures/index.html`. Pages show the `-sm`
copy. On phones, pinch-zooming swaps in the full-size copy (`site/zoom.js`). On desktop, clicking opens a
slideshow (`site/gallery.js`).

## Résumé PDF

`site/documents/DonDenton_Headshot_Resume.pdf` is the PDF every download button links to: two 8×10 in pages,
the headshot and then the résumé. It is made from the Résumé page, so the résumé is edited in one place,
`site/resume/index.html`. After changing it, run `./build.sh` and commit the PDF along with the page.

`build.sh` makes the PDF by running `scripts/resume-pdf.sh`, which uses WeasyPrint to turn HTML and CSS into
a PDF without a browser. The same input gives the same file, so `git status` shows the PDF as changed only
when it really changed. To look at a new PDF before replacing the published one, write a draft instead:
`scripts/resume-pdf.sh ~/Desktop/draft.pdf`.

The résumé's layout is the `@media print` block at the end of `site/style.css`. Printing the Résumé page
from a browser uses the same rules and gives the same one-page résumé on letter paper, which is a quick way
to preview a change. `pdf/resume.css` adds what only the PDF needs: the 8×10 page size and the headshot
page. `pdf/headshot.jpg` is the full-size photo for that page (the copies in `site/img/headshots/` are too
small to print), so replace it when the headshot changes.

The résumé has to fit on one page. The script stops with an error when it does not.

## Previewing

Any static file server pointed at `site/` works, such as `python3 -m http.server -d site`. In an Amp orb,
`amp orb services ensure` runs `.agents/serve.js`, which also serves `404.html` the way Netlify does, and
`.agents/setup` installs what `build.sh` needs.

`archive/` holds older material (email stationery and a work history) that the site does not use.
