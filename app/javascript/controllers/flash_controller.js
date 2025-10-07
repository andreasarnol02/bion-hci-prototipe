import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="flash"
export default class extends Controller {
  static targets = ["message"]
  static values = { 
    autoDismiss: { type: Number, default: 5000 },
    dismissible: { type: Boolean, default: true }
  }

  connect() {
    if (this.autoDismissValue > 0) {
      this.timeout = setTimeout(() => {
        this.dismiss()
      }, this.autoDismissValue)
    }

    // Add ARIA live region for screen readers
    this.element.setAttribute('aria-live', 'polite')
    this.element.setAttribute('aria-atomic', 'true')
  }

  disconnect() {
    if (this.timeout) {
      clearTimeout(this.timeout)
    }
  }

  dismiss(event) {
    if (event) {
      event.preventDefault()
    }

    // Clear auto-dismiss timeout
    if (this.timeout) {
      clearTimeout(this.timeout)
    }

    // Animate out
    this.element.style.transition = 'opacity 0.3s ease-out, transform 0.3s ease-out'
    this.element.style.opacity = '0'
    this.element.style.transform = 'translateY(-10px)'

    // Remove from DOM after animation
    setTimeout(() => {
      if (this.element.parentNode) {
        this.element.remove()
      }
    }, 300)
  }

  // Pause auto-dismiss on hover/focus
  pause() {
    if (this.timeout) {
      clearTimeout(this.timeout)
    }
  }

  // Resume auto-dismiss when not hovering/focused
  resume() {
    if (this.autoDismissValue > 0) {
      this.timeout = setTimeout(() => {
        this.dismiss()
      }, this.autoDismissValue)
    }
  }
}
