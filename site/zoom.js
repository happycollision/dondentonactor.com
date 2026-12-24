// When someone pinch-zooms, swap the small copies of the photos on screen for their full-size files.
// Every "-sm.jpg" photo has a full-size file of the same name without "-sm", at the same proportions.
const viewport = window.visualViewport
let queued = false

function sharpen() {
	queued = false
	if (viewport.scale < 1.1) return
	for (const img of document.querySelectorAll('main img[src$="-sm.jpg"]:not([data-sharpening])')) {
		const box = img.getBoundingClientRect()
		const onScreen =
			box.bottom > viewport.offsetTop &&
			box.top < viewport.offsetTop + viewport.height &&
			box.right > viewport.offsetLeft &&
			box.left < viewport.offsetLeft + viewport.width
		if (onScreen) upgrade(img)
	}
}

export function upgrade(img) {
	if (img.dataset.sharpening || !img.src.endsWith("-sm.jpg")) return
	img.dataset.sharpening = ""
	const full = new Image()
	full.src = img.src.replace(/-sm\.jpg$/, ".jpg")
	// Swap only once the file is ready, so the photo never blanks out mid-zoom.
	full.decode().then(
		() => (img.src = full.src),
		() => delete img.dataset.sharpening,
	)
}

function queue() {
	if (!queued) requestAnimationFrame(sharpen)
	queued = true
}

viewport?.addEventListener("resize", queue)
viewport?.addEventListener("scroll", queue)
