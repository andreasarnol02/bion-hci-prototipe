import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="tabs"
export default class extends Controller {
  static targets = ["button", "content"]
  static values = { defaultTab: String }

  connect() {
    this.showTab(this.defaultTabValue || this.buttonTargets[0]?.dataset.tab)
  }

  switch(event) {
    event.preventDefault()
    const tabName = event.currentTarget.dataset.tab
    this.showTab(tabName)
  }

  showTab(tabName) {
    // Update button states
    this.buttonTargets.forEach(button => {
      const isActive = button.dataset.tab === tabName
      
      // Remove active classes
      button.classList.remove('active', 'border-blue-500', 'text-blue-600')
      button.classList.add('border-transparent', 'text-gray-500')
      
      // Add active classes if this is the active tab
      if (isActive) {
        button.classList.add('active', 'border-blue-500', 'text-blue-600')
        button.classList.remove('border-transparent', 'text-gray-500')
        button.setAttribute('aria-selected', 'true')
        button.setAttribute('tabindex', '0')
      } else {
        button.setAttribute('aria-selected', 'false')
        button.setAttribute('tabindex', '-1')
      }
    })

    // Update content visibility
    this.contentTargets.forEach(content => {
      const isActive = content.id === `${tabName}-tab`
      content.classList.toggle('hidden', !isActive)
      content.setAttribute('aria-hidden', !isActive)
    })
  }

  // Keyboard navigation
  keydown(event) {
    const currentIndex = this.buttonTargets.findIndex(button => 
      button === event.currentTarget
    )
    
    let newIndex = currentIndex

    switch (event.key) {
      case 'ArrowLeft':
        event.preventDefault()
        newIndex = currentIndex > 0 ? currentIndex - 1 : this.buttonTargets.length - 1
        break
      case 'ArrowRight':
        event.preventDefault()
        newIndex = currentIndex < this.buttonTargets.length - 1 ? currentIndex + 1 : 0
        break
      case 'Home':
        event.preventDefault()
        newIndex = 0
        break
      case 'End':
        event.preventDefault()
        newIndex = this.buttonTargets.length - 1
        break
      default:
        return
    }

    const newButton = this.buttonTargets[newIndex]
    newButton.focus()
    this.showTab(newButton.dataset.tab)
  }
}
