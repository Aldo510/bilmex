import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["status"]

  quote(event) {
    event.preventDefault()
    const data = new FormData(event.currentTarget)
    const materials = data.getAll("materiales[]")
    const body = [
      "Hola, me gustaría solicitar una cotización.", "",
      `Nombre: ${data.get("nombre")}`,
      `Correo: ${data.get("correo")}`,
      `Teléfono: ${data.get("telefono") || "No indicado"}`,
      "Materiales:",
      ...(materials.length ? materials.map(material => `- ${material}`) : ["Por definir"]), "",
      data.get("mensaje")
    ].join("\n")
    const subject = `Solicitud de cotización — ${materials.length === 1 ? materials[0] : "Materiales de construcción"}`
    window.location.href = `mailto:ventas@bilmex.mx?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`
    this.statusTarget.textContent = "Solicitud preparada. Completa el envío en tu aplicación de correo. Si no se abrió, escríbenos a ventas@bilmex.mx."
  }
}
