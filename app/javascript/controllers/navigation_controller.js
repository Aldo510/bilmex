import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["menu", "toggle"]
  toggle() {
    const open = this.toggleTarget.getAttribute("aria-expanded") !== "true"
    this.toggleTarget.setAttribute("aria-expanded", String(open))
    this.menuTarget.classList.toggle("is-open", open)
  }
  close(event) {
    this.toggleTarget.setAttribute("aria-expanded", "false")
    this.menuTarget.classList.remove("is-open")
    if (event?.key === "Escape") this.toggleTarget.focus()
  }
}
