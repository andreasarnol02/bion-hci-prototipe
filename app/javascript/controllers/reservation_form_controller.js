import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="reservation-form"
export default class extends Controller {
  static targets = ["submitButton"]

  connect() {
    this.isSubmitting = false
  }

  submit(event) {
    // Prevent double submission
    if (this.isSubmitting) {
      event.preventDefault()
      return false
    }

    this.isSubmitting = true
    
    // Disable submit button and show loading state
    if (this.hasSubmitButtonTarget) {
      this.submitButtonTarget.disabled = true
      this.submitButtonTarget.innerHTML = `
        <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        Processing...
      `
    }

    // Re-enable after 3 seconds as a safety measure
    setTimeout(() => {
      this.isSubmitting = false
      if (this.hasSubmitButtonTarget) {
        this.submitButtonTarget.disabled = false
        this.submitButtonTarget.innerHTML = 'Confirm Reservation'
      }
    }, 3000)
  }

  // Reset form state if needed
  reset() {
    this.isSubmitting = false
    if (this.hasSubmitButtonTarget) {
      this.submitButtonTarget.disabled = false
      this.submitButtonTarget.innerHTML = 'Confirm Reservation'
    }
  }
}
