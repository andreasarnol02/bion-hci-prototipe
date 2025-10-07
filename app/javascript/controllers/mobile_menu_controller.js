import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="mobile-menu"
export default class extends Controller {
  static targets = ["menu", "button", "overlay"]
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
    this.overlayTarget.classList.remove('hidden')
    this.buttonTarget.setAttribute('aria-expanded', 'true')
    
    // Prevent body scroll
    document.body.style.overflow = 'hidden'
    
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
    this.overlayTarget.classList.add('hidden')
    this.buttonTarget.setAttribute('aria-expanded', 'false')
    
    // Restore body scroll
    document.body.style.overflow = ''
    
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

  overlayClick(event) {
    // Close menu when clicking overlay
    if (event.target === this.overlayTarget) {
      this.close()
    }
  }

  get isOpen() {
    return !this.menuTarget.classList.contains('hidden')
  }
}
