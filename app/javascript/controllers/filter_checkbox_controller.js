import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="filter-checkbox"
export default class extends Controller {
  static targets = ["checkbox", "visual", "checkmark"]

  connect() {
    this.updateVisual()
  }

  toggle() {
    this.checkboxTarget.checked = !this.checkboxTarget.checked
    this.updateVisual()
  }

  updateVisual() {
    if (this.checkboxTarget.checked) {
      this.visualTarget.classList.remove("border-gray-300")
      this.visualTarget.classList.add("border-orange-500", "bg-orange-50")
      this.checkmarkTarget.classList.remove("hidden")
    } else {
      this.visualTarget.classList.remove("border-orange-500", "bg-orange-50")
      this.visualTarget.classList.add("border-gray-300")
      this.checkmarkTarget.classList.add("hidden")
    }
  }
}
