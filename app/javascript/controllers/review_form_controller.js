import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="review-form"
export default class extends Controller {
  static targets = ["submitButton"]

  connect() {
    this.form = this.element
    this.form.addEventListener('submit', this.validateForm.bind(this))
  }

  validateForm(event) {
    const ratingField = this.form.querySelector('input[name="review[rating]"]')
    const contentField = this.form.querySelector('textarea[name="review[content]"]')
    
    let isValid = true
    let errorMessage = ""

    // Check if rating is selected
    if (!ratingField || !ratingField.value || ratingField.value === "" || ratingField.value === "0") {
      isValid = false
      errorMessage = "Please select a star rating for your experience."
      
      // Highlight the star rating section
      const starSection = this.form.querySelector('[data-controller="star-rating"]')
      if (starSection) {
        starSection.classList.add('ring-2', 'ring-red-500', 'ring-opacity-50')
        setTimeout(() => {
          starSection.classList.remove('ring-2', 'ring-red-500', 'ring-opacity-50')
        }, 3000)
      }
    }

    // Check if content is provided
    if (!contentField || !contentField.value.trim()) {
      isValid = false
      if (errorMessage) {
        errorMessage += "\nPlease write a review describing your experience."
      } else {
        errorMessage = "Please write a review describing your experience."
      }
    }

    if (!isValid) {
      event.preventDefault()
      
      // Show error message
      this.showErrorMessage(errorMessage)
      
      // Scroll to top of form
      this.form.scrollIntoView({ behavior: 'smooth', block: 'start' })
      
      return false
    }

    return true
  }

  showErrorMessage(message) {
    // Remove existing error message
    const existingError = this.form.querySelector('.client-validation-error')
    if (existingError) {
      existingError.remove()
    }

    // Create new error message
    const errorDiv = document.createElement('div')
    errorDiv.className = 'client-validation-error bg-red-50 border border-red-200 rounded-xl p-6 mb-6'
    errorDiv.innerHTML = `
      <div class="flex items-center mb-4">
        <svg class="w-6 h-6 text-red-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clip-rule="evenodd"></path>
        </svg>
        <h3 class="text-lg font-semibold text-red-800">Please complete the required fields</h3>
      </div>
      <p class="text-red-700">${message.replace('\n', '<br>')}</p>
    `

    // Insert at the beginning of the form
    this.form.insertBefore(errorDiv, this.form.firstChild)

    // Auto-remove after 5 seconds
    setTimeout(() => {
      if (errorDiv.parentNode) {
        errorDiv.remove()
      }
    }, 5000)
  }
}
