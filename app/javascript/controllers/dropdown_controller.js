import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="dropdown"
export default class extends Controller {
  static targets = ["menu", "button"]
  static classes = ["open"]

  connect() {
    this.close = this.close.bind(this)
  }

  toggle(event) {
    event.preventDefault()
    event.stopPropagation()
    
    if (this.isOpen) {
      this.close()
    } else {
      this.open()
    }
  }

  open() {
    this.menuTarget.classList.remove('hidden')
    this.buttonTarget.setAttribute('aria-expanded', 'true')
    this.element.classList.add(...this.openClasses)
    
    // Add click outside listener
    document.addEventListener('click', this.close)
    document.addEventListener('keydown', this.handleKeydown.bind(this))
    
    // Focus first menu item
    const firstFocusable = this.menuTarget.querySelector('a, button')
    if (firstFocusable) {
      firstFocusable.focus()
    }
  }

  close() {
    this.menuTarget.classList.add('hidden')
    this.buttonTarget.setAttribute('aria-expanded', 'false')
    this.element.classList.remove(...this.openClasses)
    
    // Remove listeners
    document.removeEventListener('click', this.close)
    document.removeEventListener('keydown', this.handleKeydown.bind(this))
    
    // Return focus to button
    this.buttonTarget.focus()
  }

  handleKeydown(event) {
    if (event.key === 'Escape') {
      event.preventDefault()
      this.close()
    }
  }

  get isOpen() {
    return !this.menuTarget.classList.contains('hidden')
  }
}
