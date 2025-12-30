import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { url: String }

  connect() {
    // console.log("Ping controller connected")
  }

  ping(event) {
    event.preventDefault()
    
    const button = event.currentTarget
    const originalText = button.textContent
    
    button.disabled = true
    button.textContent = "..."
    
    fetch(this.urlValue, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
        "Content-Type": "application/json"
      }
    })
    .then(response => response.json())
    .then(data => {
      console.log("Ping success:", data)
      button.disabled = false
      button.textContent = originalText
    })
    .catch(error => {
      console.error("Ping error:", error)
      button.disabled = false
      button.textContent = originalText
      alert("Błąd połączenia")
    })
  }
}
