import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { 
    autoDismiss: { type: Boolean, default: true },
    delay: { type: Number, default: 5000 }
  }

  connect() {
    if (this.autoDismissValue) {
      this.timeout = setTimeout(() => {
        this.dismiss()
      }, this.delayValue)
    }

    // Add entrance animation
    this.element.classList.add('transform', 'transition-all', 'duration-300', 'translate-x-full')
    
    requestAnimationFrame(() => {
      this.element.classList.remove('translate-x-full')
      this.element.classList.add('translate-x-0')
    })
  }

  disconnect() {
    if (this.timeout) {
      clearTimeout(this.timeout)
    }
  }

  dismiss() {
    // Add exit animation
    this.element.classList.add('transform', 'transition-all', 'duration-300', 'translate-x-full', 'opacity-0')
    
    setTimeout(() => {
      this.element.remove()
    }, 300)
  }
}
