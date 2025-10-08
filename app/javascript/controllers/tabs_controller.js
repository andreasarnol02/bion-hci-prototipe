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
    // Update button states with smooth transitions
    this.buttonTargets.forEach(button => {
      const isActive = button.dataset.tab === tabName
      
      // Add transition classes if not present
      if (!button.classList.contains('transition-all')) {
        button.classList.add('transition-all', 'duration-200', 'ease-in-out')
      }
      
      // Remove active classes
      button.classList.remove('active', 'border-orange-500', 'text-orange-600', 'bg-orange-50')
      button.classList.add('border-transparent', 'text-gray-500', 'hover:text-gray-700', 'hover:border-gray-300')
      
      // Add active classes if this is the active tab
      if (isActive) {
        button.classList.add('active', 'border-orange-500', 'text-orange-600', 'bg-orange-50')
        button.classList.remove('border-transparent', 'text-gray-500', 'hover:text-gray-700', 'hover:border-gray-300')
        button.setAttribute('aria-selected', 'true')
        button.setAttribute('tabindex', '0')
      } else {
        button.setAttribute('aria-selected', 'false')
        button.setAttribute('tabindex', '-1')
      }
    })

    // Update content visibility with smooth fade animations
    this.contentTargets.forEach(content => {
      const isActive = content.id === `${tabName}-tab`
      
      // Add transition classes if not present
      if (!content.classList.contains('transition-all')) {
        content.classList.add('transition-all', 'duration-300', 'ease-in-out')
      }
      
      if (isActive) {
        // Show the active content with smooth fade in
        content.style.opacity = '0'
        content.style.transform = 'translateY(8px)'
        content.classList.remove('hidden')
        content.setAttribute('aria-hidden', 'false')
        
        // Trigger fade in animation
        setTimeout(() => {
          content.style.opacity = '1'
          content.style.transform = 'translateY(0)'
        }, 50)
      } else {
        // Hide inactive content with fade out
        content.style.opacity = '0'
        content.style.transform = 'translateY(8px)'
        content.setAttribute('aria-hidden', 'true')
        
        // Hide after animation completes
        setTimeout(() => {
          if (content.style.opacity === '0') {
            content.classList.add('hidden')
          }
        }, 300)
      }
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
