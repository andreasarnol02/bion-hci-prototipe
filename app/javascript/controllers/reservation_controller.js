import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["dateInput", "timeSlots", "partySizeInput", "submitButton"]
  static values = { restaurantId: Number }

  connect() {
    this.updateSubmitButton()
  }

  updateTimes() {
    const selectedDate = this.getSelectedDate()
    if (!selectedDate) return

    // Fetch available times for the selected date
    const url = `/restaurants/${this.restaurantIdValue}/available_times?date=${selectedDate}`
    
    fetch(url, {
      headers: {
        "Accept": "text/html",
        "X-Requested-With": "XMLHttpRequest"
      }
    })
    .then(response => response.text())
    .then(html => {
      this.timeSlotsTarget.innerHTML = html
      this.updateSubmitButton()
    })
    .catch(error => {
      console.error('Error fetching times:', error)
    })
  }

  updateSubmitButton() {
    const hasDate = this.getSelectedDate()
    const hasTime = this.getSelectedTime()
    const hasPartySize = this.getSelectedPartySize()
    
    const isValid = hasDate && hasTime && hasPartySize
    
    if (this.hasSubmitButtonTarget) {
      this.submitButtonTarget.disabled = !isValid
      
      if (isValid) {
        this.submitButtonTarget.classList.remove('opacity-50', 'cursor-not-allowed')
        this.submitButtonTarget.classList.add('hover:bg-blue-700')
      } else {
        this.submitButtonTarget.classList.add('opacity-50', 'cursor-not-allowed')
        this.submitButtonTarget.classList.remove('hover:bg-blue-700')
      }
    }
  }

  getSelectedDate() {
    const dateInput = this.element.querySelector('input[name="reservation[reservation_date]"]:checked')
    return dateInput ? dateInput.value : null
  }

  getSelectedTime() {
    const timeInput = this.element.querySelector('input[name="reservation[reservation_time]"]:checked')
    return timeInput ? timeInput.value : null
  }

  getSelectedPartySize() {
    const partySizeInput = this.element.querySelector('input[name="reservation[party_size]"]:checked')
    return partySizeInput ? partySizeInput.value : null
  }

  // Handle form submission
  submit(event) {
    event.preventDefault()
    
    const form = event.target
    const formData = new FormData(form)
    
    // Show loading state
    this.setLoadingState(true)
    
    fetch(form.action, {
      method: 'POST',
      body: formData,
      headers: {
        'X-Requested-With': 'XMLHttpRequest',
        'Accept': 'text/vnd.turbo-stream.html'
      }
    })
    .then(response => {
      if (response.ok) {
        return response.text()
      } else {
        throw new Error('Network response was not ok')
      }
    })
    .then(html => {
      // Handle Turbo Stream response
      Turbo.renderStreamMessage(html)
      this.setLoadingState(false)
    })
    .catch(error => {
      console.error('Error:', error)
      this.setLoadingState(false)
    })
  }

  setLoadingState(loading) {
    if (this.hasSubmitButtonTarget) {
      if (loading) {
        this.submitButtonTarget.disabled = true
        this.submitButtonTarget.innerHTML = `
          <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          Processing...
        `
      } else {
        this.submitButtonTarget.disabled = false
        this.submitButtonTarget.innerHTML = 'Confirm Reservation'
      }
    }
  }
}
