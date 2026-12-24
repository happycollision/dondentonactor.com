# DonDentonActor.com

## Hand-built redesign (`site/`)

`site/` is a December 2026 redesign in plain HTML, CSS, and a little JavaScript, with no build step. Edit
the files directly. Every page repeats the same header and footer, so a nav change touches each
`index.html`. It is not deployed yet: Netlify still builds the SvelteKit app below. To switch, set
`publish = "site/"` and remove `command` in `netlify.toml`.

- Preview: `bun .agents/serve.js` (set `PORT`), or `amp orb services ensure` in an orb.
- Add a photo: `scripts/web-image.sh <original> site/img/shows/<Name>` makes 1600px and 800px copies,
  then copy a `<figure>` in `site/pictures/index.html`.
- The résumé page prints cleanly from the browser. `site/documents/` holds the PDF the site links to.

## SvelteKit site (current production)

Ensure Poppler is installed for manipulating PDFs

```
brew install poppler
```

Update resumé via `npm run updateResume`.

- dev: `npm run dev`
- build: `npm run build`
- format: `npm run format`
- check: `npm run check`
- test: `npm run test`

This deploys via Netlify, and uses `npm run netlify` to build. That step adds
image caching to Netlify itself.

# create-svelte

Everything you need to build a Svelte project, powered by [`create-svelte`](https://github.com/sveltejs/kit/tree/master/packages/create-svelte).

## Creating a project

If you're seeing this, you've probably already done this step. Congrats!

```bash
# create a new project in the current directory
npm create svelte@latest

# create a new project in my-app
npm create svelte@latest my-app
```

## Developing

Once you've created a project and installed dependencies with `npm install` (or `pnpm install` or `yarn`), start a development server:

```bash
npm run dev

# or start the server and open the app in a new browser tab
npm run dev -- --open
```

## Building

To create a production version of your app:

```bash
npm run build
```

You can preview the production build with `npm run preview`.

> To deploy your app, you may need to install an [adapter](https://kit.svelte.dev/docs/adapters) for your target environment.
