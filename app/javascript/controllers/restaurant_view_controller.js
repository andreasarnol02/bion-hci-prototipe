import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["listView", "mapView", "listButton", "mapButton"]

  connect() {
    // Initialize with list view active
    this.currentView = 'list'
    this.showListView()
  }

  showListView(event) {
    if (event) event.preventDefault()
    
    if (this.currentView === 'list') return
    this.currentView = 'list'
    
    // Add transition classes
    this.listViewTarget.classList.add("transition-all", "duration-300", "ease-in-out")
    this.mapViewTarget.classList.add("transition-all", "duration-300", "ease-in-out")
    
    // Animate out map view
    this.mapViewTarget.classList.add("opacity-0", "scale-95")
    
    setTimeout(() => {
      // Hide map view and show list view
      this.mapViewTarget.classList.add("hidden")
      this.listViewTarget.classList.remove("hidden")
      
      // Reset and animate in list view
      this.listViewTarget.classList.add("opacity-0", "scale-95")
      
      requestAnimationFrame(() => {
        this.listViewTarget.classList.remove("opacity-0", "scale-95")
        this.listViewTarget.classList.add("opacity-100", "scale-100")
      })
    }, 150)
    
    // Update button styles with animation
    this.updateButtonStyles('list')
  }

  showMapView(event) {
    if (event) event.preventDefault()
    
    if (this.currentView === 'map') return
    this.currentView = 'map'
    
    // Add transition classes
    this.listViewTarget.classList.add("transition-all", "duration-300", "ease-in-out")
    this.mapViewTarget.classList.add("transition-all", "duration-300", "ease-in-out")
    
    // Animate out list view
    this.listViewTarget.classList.add("opacity-0", "scale-95")
    
    setTimeout(() => {
      // Hide list view and show map view
      this.listViewTarget.classList.add("hidden")
      this.mapViewTarget.classList.remove("hidden")
      
      // Reset and animate in map view
      this.mapViewTarget.classList.add("opacity-0", "scale-95")
      
      requestAnimationFrame(() => {
        this.mapViewTarget.classList.remove("opacity-0", "scale-95")
        this.mapViewTarget.classList.add("opacity-100", "scale-100")
      })
      
      // Trigger map resize after animation
      this.triggerMapResize()
    }, 150)
    
    // Update button styles with animation
    this.updateButtonStyles('map')
  }

  updateButtonStyles(activeView) {
    // Remove all active/inactive classes first
    const allClasses = ["bg-white", "text-gray-900", "shadow-sm", "text-gray-500", "scale-105", "ring-2", "ring-orange-200"]
    this.listButtonTarget.classList.remove(...allClasses)
    this.mapButtonTarget.classList.remove(...allClasses)
    
    // Add transition classes
    this.listButtonTarget.classList.add("transition-all", "duration-200", "ease-in-out")
    this.mapButtonTarget.classList.add("transition-all", "duration-200", "ease-in-out")
    
    if (activeView === 'list') {
      this.listButtonTarget.classList.add("bg-white", "text-gray-900", "shadow-sm", "scale-105", "ring-2", "ring-orange-200")
      this.mapButtonTarget.classList.add("text-gray-500")
    } else {
      this.mapButtonTarget.classList.add("bg-white", "text-gray-900", "shadow-sm", "scale-105", "ring-2", "ring-orange-200")
      this.listButtonTarget.classList.add("text-gray-500")
    }
  }

  triggerMapResize() {
    setTimeout(() => {
      const mapElement = document.getElementById('restaurants-map')
      if (mapElement) {
        // Get the Stimulus controller for the map
        const mapController = this.application.getControllerForElementAndIdentifier(mapElement, 'google-maps')
        if (mapController && mapController.reinitialize) {
          mapController.reinitialize()
        }
      }
    }, 300)
  }

  requestLocation(event) {
    if (event) event.preventDefault()
    
    if (navigator.geolocation) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          const lat = position.coords.latitude
          const lng = position.coords.longitude
          
          // Redirect to current page with location parameters
          const url = new URL(window.location)
          url.searchParams.set('latitude', lat)
          url.searchParams.set('longitude', lng)
          window.location.href = url.toString()
        },
        (error) => {
          console.error('Error getting location:', error)
          alert('Unable to get your location. Please enable location services.')
        }
      )
    } else {
      alert('Geolocation is not supported by this browser.')
    }
  }
}