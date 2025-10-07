import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="favorite"
export default class extends Controller {
  static values = { 
    restaurantId: Number,
    favorited: Boolean 
  }

  toggle(event) {
    event.preventDefault()
    
    const button = event.currentTarget
    const icon = button.querySelector('svg')
    
    // Optimistic UI update
    this.updateUI(button, icon, !this.favoritedValue)
    
    // Show loading state
    button.disabled = true
    button.classList.add('opacity-50')
    
    // Let Turbo handle the request
    // The form will be submitted and the response will update the UI
  }

  // Called when Turbo request completes successfully
  turbo:submit-end(event) {
    const button = this.element.querySelector('button')
    button.disabled = false
    button.classList.remove('opacity-50')
    
    if (event.detail.success) {
      // Toggle the favorited state
      this.favoritedValue = !this.favoritedValue
      this.showFeedback(button, this.favoritedValue ? 'Added to favorites' : 'Removed from favorites')
    } else {
      // Revert optimistic update on error
      const icon = button.querySelector('svg')
      this.updateUI(button, icon, this.favoritedValue)
      this.showError('Something went wrong. Please try again.')
    }
  }

  updateUI(button, icon, isFavorited) {
    // Update icon
    if (isFavorited) {
      icon.classList.add('text-red-500')
      icon.classList.remove('text-gray-400')
      icon.setAttribute('fill', 'currentColor')
    } else {
      icon.classList.remove('text-red-500')
      icon.classList.add('text-gray-400')
      icon.setAttribute('fill', 'none')
    }

    // Update button title and ARIA label
    const label = isFavorited ? 'Remove from favorites' : 'Add to favorites'
    button.title = label
    button.setAttribute('aria-label', label)
  }

  showFeedback(button, message) {
    // Create temporary feedback element
    const feedback = document.createElement('div')
    feedback.className = 'absolute -top-8 left-1/2 transform -translate-x-1/2 bg-gray-900 text-white text-xs px-2 py-1 rounded whitespace-nowrap z-10'
    feedback.textContent = message
    feedback.setAttribute('role', 'status')
    feedback.setAttribute('aria-live', 'polite')

    // Position relative to button
    button.style.position = 'relative'
    button.appendChild(feedback)

    // Remove after 2 seconds
    setTimeout(() => {
      if (feedback.parentNode) {
        feedback.remove()
      }
    }, 2000)
  }

  showError(message) {
    // You could integrate with your flash message system here
    console.error(message)
    
    // Or show a temporary error message
    const errorDiv = document.createElement('div')
    errorDiv.className = 'fixed top-4 right-4 bg-red-500 text-white px-4 py-2 rounded shadow-lg z-50'
    errorDiv.textContent = message
    errorDiv.setAttribute('role', 'alert')
    
    document.body.appendChild(errorDiv)
    
    setTimeout(() => {
      if (errorDiv.parentNode) {
        errorDiv.remove()
      }
    }, 3000)
  }
}
