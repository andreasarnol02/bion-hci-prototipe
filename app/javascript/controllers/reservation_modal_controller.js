import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { url: String }

  async openModal() {
    try {
      // Fetch the reservation form
      const response = await fetch(this.urlValue, {
        method: 'GET',
        headers: {
          'Accept': 'text/vnd.turbo-stream.html',
          'X-Requested-With': 'XMLHttpRequest'
        }
      })

      if (response.ok) {
        const html = await response.text()
        Turbo.renderStreamMessage(html)
        
        // Open the modal after form is loaded
        setTimeout(() => {
          const modal = document.querySelector('[data-controller="modal"]')
          if (modal) {
            const modalController = this.application.getControllerForElementAndIdentifier(modal, 'modal')
            if (modalController) {
              modalController.open()
            }
          }
        }, 100)
      }
    } catch (error) {
      console.error('Error loading reservation form:', error)
    }
  }
}
