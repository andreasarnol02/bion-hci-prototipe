import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "backdrop", "content"]
  static classes = ["open", "closed"]
  static values = { 
    allowBackdropClose: { type: Boolean, default: true },
    allowEscapeClose: { type: Boolean, default: true }
  }

  connect() {
    // Bind escape key handler
    this.boundEscapeHandler = this.handleEscape.bind(this)
    
    // Set initial state
    this.modalTarget.classList.add("hidden")
    
    // Add to body to ensure proper z-index
    if (!document.body.contains(this.modalTarget)) {
      document.body.appendChild(this.modalTarget)
    }
  }

  disconnect() {
    document.removeEventListener("keydown", this.boundEscapeHandler)
    this.close()
  }

  open() {
    // Prevent body scroll
    document.body.style.overflow = "hidden"
    
    // Add mobile viewport meta tag adjustment for better mobile experience
    const viewport = document.querySelector('meta[name="viewport"]')
    if (viewport) {
      this.originalViewport = viewport.content
      viewport.content = 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no'
    }
    
    // Show modal
    this.modalTarget.classList.remove("hidden")
    
    // Add event listeners
    document.addEventListener("keydown", this.boundEscapeHandler)
    
    // Trigger opening animation
    requestAnimationFrame(() => {
      this.backdropTarget.classList.remove("opacity-0")
      this.backdropTarget.classList.add("opacity-100")
      
      this.contentTarget.classList.remove("opacity-0", "scale-95", "translate-y-4")
      this.contentTarget.classList.add("opacity-100", "scale-100", "translate-y-0")
    })

    // Focus first input
    setTimeout(() => {
      const firstInput = this.modalTarget.querySelector('input, select, textarea, button')
      if (firstInput) {
        firstInput.focus()
      }
    }, 100)

    // Dispatch custom event
    this.dispatch("opened")
  }

  close() {
    // Start closing animation
    this.backdropTarget.classList.remove("opacity-100")
    this.backdropTarget.classList.add("opacity-0")
    
    this.contentTarget.classList.remove("opacity-100", "scale-100", "translate-y-0")
    this.contentTarget.classList.add("opacity-0", "scale-95", "translate-y-4")
    
    // Hide modal after animation
    setTimeout(() => {
      this.modalTarget.classList.add("hidden")
      document.body.style.overflow = ""
      document.removeEventListener("keydown", this.boundEscapeHandler)
      
      // Restore original viewport if it was changed
      if (this.originalViewport) {
        const viewport = document.querySelector('meta[name="viewport"]')
        if (viewport) {
          viewport.content = this.originalViewport
        }
        this.originalViewport = null
      }
      
      // Dispatch custom event
      this.dispatch("closed")
    }, 200)
  }

  backdropClick(event) {
    if (event.target === this.backdropTarget && this.allowBackdropCloseValue) {
      this.close()
    }
  }

  handleEscape(event) {
    if (event.key === "Escape" && this.allowEscapeCloseValue) {
      this.close()
    }
  }

  // Action to handle successful form submission
  success() {
    this.close()
  }

  // Action to handle form errors (keep modal open)
  error() {
    // Modal stays open to show errors
    // Optionally scroll to top of modal to show errors
    this.contentTarget.scrollTop = 0
  }
}
