import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["listView", "mapView", "listButton", "mapButton"]

  connect() {
    this.showListView()
  }

  showListView(event) {
    if (event) event.preventDefault()
    
    // Show/hide views
    this.listViewTarget.classList.remove("hidden")
    this.mapViewTarget.classList.add("hidden")
    
    // Update button styles
    this.listButtonTarget.classList.add("bg-white", "text-gray-900", "shadow-sm")
    this.listButtonTarget.classList.remove("text-gray-500")
    
    this.mapButtonTarget.classList.remove("bg-white", "text-gray-900", "shadow-sm")
    this.mapButtonTarget.classList.add("text-gray-500")
  }

  showMapView(event) {
    if (event) event.preventDefault()
    
    // Show/hide views
    this.listViewTarget.classList.add("hidden")
    this.mapViewTarget.classList.remove("hidden")
    
    // Update button styles
    this.mapButtonTarget.classList.add("bg-white", "text-gray-900", "shadow-sm")
    this.mapButtonTarget.classList.remove("text-gray-500")
    
    this.listButtonTarget.classList.remove("bg-white", "text-gray-900", "shadow-sm")
    this.listButtonTarget.classList.add("text-gray-500")

    // Trigger map resize after view is shown
    this.triggerMapResize()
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