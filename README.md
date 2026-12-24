# DonDentonActor.com

The site is plain HTML, CSS, and a little JavaScript in `site/`, with no framework. Netlify publishes `site/`
exactly as committed: push to `master` and it goes live.

## Editing

Edit the files in `site/` directly. Each page is `site/<page>/index.html`, and `site/style.css` styles them
all.

The head tags, header, and footer that every page shares live in `partials/`. In the pages they sit between
`<!--begin-include "…" -->` and `<!--end-include-->` comments, so don't edit them there. Edit the partial,
then run:

```
./build.sh
```

It copies the partials into every page, and you commit the result. `build.sh` uses `hxincl` from
html-xml-utils (`brew install html-xml-utils`). hxincl rewrites each page in a normalized form (for example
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

`site/documents/DonDenton_Headshot_Resume.pdf` is the PDF every download button links to. Replace the file
to update it. The Résumé page prints cleanly from the browser (two pages, without the site's header and
photos), which can be the starting point for a new PDF.

## Previewing

Any static file server pointed at `site/` works, such as `python3 -m http.server -d site`. In an Amp orb,
`amp orb services ensure` runs `.agents/serve.js`, which also serves `404.html` the way Netlify does.

`archive/` holds older material (email stationery and a work history) that the site does not use.
