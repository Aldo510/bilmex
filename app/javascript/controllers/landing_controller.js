import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["status", "submit", "token"]

  async quote(event) {
    event.preventDefault()
    if (this.submitTarget.disabled) return
    const form = event.currentTarget
    this.submitTarget.disabled = true
    this.statusTarget.textContent = "Enviando tu solicitud…"
    form.setAttribute("aria-busy", "true")

    try {
      const response = await fetch(form.action, {
        method: "POST",
        headers: {
          "Accept": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]')?.content || ""
        },
        credentials: "same-origin",
        body: new FormData(form)
      })
      const result = await response.json()
      if (!response.ok) {
        this.statusTarget.textContent = result.error || "No pudimos enviar tu solicitud. Inténtalo de nuevo."
        return
      }
      this.statusTarget.textContent = result.message
      form.reset()
      this.tokenTarget.value = result.form_token
      this.tokenTarget.defaultValue = result.form_token
    } catch (_) {
      this.statusTarget.textContent = "No pudimos confirmar el envío. Revisa tu conexión o escríbenos a ventas@bilmex.com.mx."
    } finally {
      this.submitTarget.disabled = false
      form.removeAttribute("aria-busy")
    }
  }
}
