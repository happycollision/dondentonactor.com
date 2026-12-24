// Serves site/ the way Netlify serves a folder of static files: index.html for folders, a redirect to add
// the trailing slash, and 404.html for missing pages.
const root = new URL("../site/", import.meta.url).pathname

Bun.serve({
	port: process.env.PORT,
	async fetch(request) {
		let path = decodeURIComponent(new URL(request.url).pathname)
		const notFound = () => new Response(Bun.file(root + "404.html"), { status: 404 })
		if (path.split("/").some((part) => part.startsWith("."))) return notFound()
		if (path.endsWith("/")) path += "index.html"
		const file = Bun.file(root + path)
		if (await file.exists()) return new Response(file)
		if (await Bun.file(root + path + "/index.html").exists()) return Response.redirect(path + "/", 301)
		return notFound()
	},
})
