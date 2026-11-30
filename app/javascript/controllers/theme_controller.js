import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button"]

  connect() {
    this.preference = window.bilmexThemePreference || null
    this.media = window.matchMedia("(prefers-color-scheme: dark)")
    this.onSystemChange = () => { if (!this.preference) this.apply() }
    this.onStorage = (event) => {
      if (event.key === "bilmex-theme" || event.key === null) {
        this.preference = ["light", "dark"].includes(event.newValue) ? event.newValue : null
        this.apply()
      }
    }
    this.media.addEventListener("change", this.onSystemChange)
    window.addEventListener("storage", this.onStorage)
    this.apply()
  }

  disconnect() {
    this.media.removeEventListener("change", this.onSystemChange)
    window.removeEventListener("storage", this.onStorage)
  }

  toggle() {
    this.preference = document.documentElement.dataset.theme === "dark" ? "light" : "dark"
    this.save()
    this.apply()
  }


  save() {
    try {
      if (this.preference) localStorage.setItem("bilmex-theme", this.preference)
      else localStorage.removeItem("bilmex-theme")
    } catch (_) { /* The current visit still supports theme changes. */ }
  }

  apply() {
    window.bilmexThemePreference = this.preference
    const theme = this.preference || (this.media.matches ? "dark" : "light")
    document.documentElement.dataset.theme = theme
    this.buttonTarget.textContent = theme === "dark" ? "☀" : "☾"
    document.querySelectorAll('meta[name="theme-color"]').forEach(meta => {
      meta.content = theme === "dark" ? "#004A9B" : "#FF6000"
      meta.removeAttribute("media")
    })
    this.buttonTarget.setAttribute("aria-label", `Activar modo ${theme === "dark" ? "claro" : "oscuro"}`)
    this.buttonTarget.setAttribute("aria-pressed", String(theme === "dark"))
  }
}
