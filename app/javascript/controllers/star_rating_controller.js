import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="star-rating"
export default class extends Controller {
  static targets = ["star", "hiddenField", "description"]
  static values = { rating: Number }

  connect() {
    this.selectedRating = this.ratingValue || 0
    this.descriptions = [
      "Click the stars to rate your experience",
      "Poor - Not recommended",
      "Fair - Below expectations", 
      "Good - Met expectations",
      "Very Good - Exceeded expectations",
      "Excellent - Outstanding experience!"
    ]
    
    // Initialize display
    this.updateStars(this.selectedRating)
    this.updateDescription(this.selectedRating)
    
    // Set initial value in hidden field
    if (this.hasHiddenFieldTarget) {
      this.hiddenFieldTarget.value = this.selectedRating || ""
    }
  }

  selectRating(event) {
    const rating = parseInt(event.currentTarget.dataset.rating)
    this.selectedRating = rating

    if (this.hasHiddenFieldTarget) {
      this.hiddenFieldTarget.value = rating
      // Trigger change event to ensure form validation knows about the change
      this.hiddenFieldTarget.dispatchEvent(new Event('change', { bubbles: true }))
      console.log('Rating set to:', rating, 'Hidden field value:', this.hiddenFieldTarget.value) // Debug log
    }

    this.updateStars(rating)
    this.updateDescription(rating)

    // Add visual feedback
    event.currentTarget.classList.add('scale-110')
    setTimeout(() => {
      event.currentTarget.classList.remove('scale-110')
    }, 150)
  }

  hoverRating(event) {
    const rating = parseInt(event.currentTarget.dataset.rating)
    this.updateStars(rating)
    this.updateDescription(rating)
  }

  resetHover() {
    this.updateStars(this.selectedRating)
    this.updateDescription(this.selectedRating)
  }

  updateStars(rating) {
    this.starTargets.forEach((star, index) => {
      star.classList.remove('text-gray-300', 'text-yellow-400', 'text-yellow-500')
      
      if (index < rating) {
        star.classList.add('text-yellow-400')
        star.style.transform = 'scale(1.1)'
      } else {
        star.classList.add('text-gray-300')
        star.style.transform = 'scale(1)'
      }
    })
  }

  updateDescription(rating) {
    if (this.hasDescriptionTarget) {
      this.descriptionTarget.textContent = this.descriptions[rating]
      
      // Add color based on rating
      this.descriptionTarget.classList.remove('text-gray-700', 'text-red-600', 'text-orange-600', 'text-yellow-600', 'text-green-600', 'text-blue-600')
      
      switch(rating) {
        case 1:
          this.descriptionTarget.classList.add('text-red-600')
          break
        case 2:
          this.descriptionTarget.classList.add('text-orange-600')
          break
        case 3:
          this.descriptionTarget.classList.add('text-yellow-600')
          break
        case 4:
          this.descriptionTarget.classList.add('text-green-600')
          break
        case 5:
          this.descriptionTarget.classList.add('text-blue-600')
          break
        default:
          this.descriptionTarget.classList.add('text-gray-700')
      }
    }
  }
}
