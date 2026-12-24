// On wider screens, opens gallery photos in a full-screen viewer. On phones the viewer would show a photo
// smaller than the page does, so a tap sharpens the photo in place and pinch-zooming does the rest (zoom.js).
// Without JavaScript, each photo links to its large file.
import { upgrade } from "/zoom.js"

const phone = matchMedia("(max-width: 820px)")
const links = [...document.querySelectorAll(".gallery a")]
const dialog = document.createElement("dialog")
dialog.className = "lightbox"
dialog.innerHTML = `
	<button class="prev" aria-label="Previous photo">‹</button>
	<img alt="" />
	<button class="next" aria-label="Next photo">›</button>
	<p></p>
	<button class="close" aria-label="Close">×</button>`
document.body.append(dialog)

const image = dialog.querySelector("img")
const caption = dialog.querySelector("p")
let index = 0

function show(i) {
	index = (i + links.length) % links.length
	const link = links[index]
	const figure = link.closest("figure")
	const section = link.closest(".show")
	image.src = link.href
	image.alt = link.querySelector("img").alt
	caption.textContent = [section.querySelector("h2").textContent, figure.querySelector("figcaption")?.textContent]
		.filter(Boolean)
		.join(". ")
	const credit = section.querySelector(".credit")
	if (credit) caption.textContent += ` · ${credit.textContent}`
}

links.forEach((link, i) =>
	link.addEventListener("click", (event) => {
		event.preventDefault()
		if (phone.matches) return upgrade(link.querySelector("img"))
		show(i)
		dialog.showModal()
	}),
)
dialog.querySelector(".prev").addEventListener("click", () => show(index - 1))
dialog.querySelector(".next").addEventListener("click", () => show(index + 1))
dialog.querySelector(".close").addEventListener("click", () => dialog.close())
dialog.addEventListener("click", (event) => {
	if (event.target === dialog) dialog.close()
})
dialog.addEventListener("keydown", (event) => {
	if (event.key === "ArrowLeft") show(index - 1)
	if (event.key === "ArrowRight") show(index + 1)
})
