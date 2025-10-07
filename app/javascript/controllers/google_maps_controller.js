import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["map"]
  static values = { 
    lat: Number, 
    lng: Number, 
    name: String, 
    address: String,
    restaurants: Array
  }

  connect() {
    // Always wait for Google Maps to be ready
    this.initializeWhenReady()
  }

  initializeWhenReady() {
    if (window.google && window.google.maps) {
      // Google Maps is ready, but wait a bit for DOM to be stable
      setTimeout(() => this.safeInitialize(), 100)
    } else {
      // Wait for Google Maps to load
      const checkGoogleMaps = () => {
        if (window.google && window.google.maps) {
          setTimeout(() => this.safeInitialize(), 100)
        } else {
          setTimeout(checkGoogleMaps, 100)
        }
      }
      checkGoogleMaps()
    }
  }

  safeInitialize() {
    // Don't initialize if already done
    if (this.map) return

    const mapOptions = {
      zoom: this.hasRestaurantsValue ? 11 : 15,
      center: this.getMapCenter(),
      mapTypeControl: false,
      streetViewControl: false,
      fullscreenControl: true,
      zoomControl: true,
      styles: [
        {
          featureType: "poi.business",
          stylers: [{ visibility: "off" }]
        }
      ]
    }

    this.map = new google.maps.Map(this.mapTarget, mapOptions)

    // Add markers
    if (this.hasRestaurantsValue && this.restaurantsValue.length > 0) {
      this.addRestaurantMarkers()
    } else if (this.hasLatValue && this.hasLngValue) {
      this.addSingleMarker()
    }
  }

  getMapCenter() {
    if (this.hasRestaurantsValue && this.restaurantsValue.length > 0) {
      // Calculate center from restaurants
      let totalLat = 0
      let totalLng = 0
      let validCount = 0

      this.restaurantsValue.forEach(restaurant => {
        const lat = parseFloat(restaurant.latitude)
        const lng = parseFloat(restaurant.longitude)
        if (!isNaN(lat) && !isNaN(lng)) {
          totalLat += lat
          totalLng += lng
          validCount++
        }
      })

      if (validCount > 0) {
        return {
          lat: totalLat / validCount,
          lng: totalLng / validCount
        }
      }
    }

    // Fallback to provided coordinates or Jakarta
    return {
      lat: this.latValue || -6.2088,
      lng: this.lngValue || 106.8456
    }
  }

  addSingleMarker() {
    const marker = new google.maps.Marker({
      position: { lat: this.latValue, lng: this.lngValue },
      map: this.map,
      title: this.nameValue,
      icon: {
        url: 'data:image/svg+xml;charset=UTF-8,' + encodeURIComponent(`
          <svg width="32" height="32" viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M16 2C11.6 2 8 5.6 8 10C8 16 16 30 16 30S24 16 24 10C24 5.6 20.4 2 16 2ZM16 14C13.8 14 12 12.2 12 10S13.8 6 16 6S20 7.8 20 10S18.2 14 16 14Z" fill="#DC2626"/>
            <circle cx="16" cy="10" r="3" fill="white"/>
          </svg>
        `),
        scaledSize: new google.maps.Size(32, 32),
        anchor: new google.maps.Point(16, 32)
      }
    })

    const infoWindow = new google.maps.InfoWindow({
      content: `
        <div class="p-2">
          <h3 class="font-semibold text-gray-900">${this.nameValue}</h3>
          <p class="text-sm text-gray-600 mt-1">${this.addressValue}</p>
        </div>
      `
    })

    marker.addListener('click', () => {
      infoWindow.open(this.map, marker)
    })
  }

  addRestaurantMarkers() {
    const bounds = new google.maps.LatLngBounds()
    let markersAdded = 0

    this.restaurantsValue.forEach((restaurant, index) => {
      const lat = parseFloat(restaurant.latitude)
      const lng = parseFloat(restaurant.longitude)
      
      if (!isNaN(lat) && !isNaN(lng)) {
        const position = { lat: lat, lng: lng }
        
        const marker = new google.maps.Marker({
          position: position,
          map: this.map,
          title: restaurant.name,
          icon: {
            url: 'data:image/svg+xml;charset=UTF-8,' + encodeURIComponent(`
              <svg width="28" height="28" viewBox="0 0 28 28" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M14 2C10.1 2 7 5.1 7 9C7 14 14 26 14 26S21 14 21 9C21 5.1 17.9 2 14 2ZM14 12C12.3 12 11 10.7 11 9S12.3 6 14 6S17 7.3 17 9S15.7 12 14 12Z" fill="#2563EB"/>
                <circle cx="14" cy="9" r="2.5" fill="white"/>
              </svg>
            `),
            scaledSize: new google.maps.Size(28, 28),
            anchor: new google.maps.Point(14, 28)
          }
        })

        const infoWindow = new google.maps.InfoWindow({
          content: `
            <div class="p-3 max-w-xs">
              <h3 class="font-semibold text-gray-900">${restaurant.name}</h3>
              <p class="text-sm text-gray-600 mt-1">${restaurant.cuisine_type}</p>
              <p class="text-xs text-gray-500 mt-1">${restaurant.address}</p>
              <div class="flex items-center mt-2">
                <div class="flex items-center">
                  ${Array.from({length: 5}, (_, i) => 
                    `<svg class="w-3 h-3 ${i < Math.floor(parseFloat(restaurant.rating)) ? 'text-yellow-400' : 'text-gray-300'}" fill="currentColor" viewBox="0 0 20 20">
                      <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"></path>
                    </svg>`
                  ).join('')}
                  <span class="ml-1 text-xs text-gray-600">${restaurant.rating}</span>
                </div>
                <span class="ml-2 text-sm font-medium">${'$'.repeat(restaurant.price_range)}</span>
              </div>
              <a href="/restaurants/${restaurant.slug}" class="inline-block mt-2 px-3 py-1 bg-blue-600 text-white text-xs rounded hover:bg-blue-700">
                View Details
              </a>
            </div>
          `
        })

        marker.addListener('click', () => {
          infoWindow.open(this.map, marker)
        })

        bounds.extend(position)
        markersAdded++
      }
    })

    // Fit bounds if we have multiple markers
    if (markersAdded > 1) {
      this.map.fitBounds(bounds)
      // Prevent zooming too close
      google.maps.event.addListenerOnce(this.map, 'bounds_changed', () => {
        if (this.map.getZoom() > 15) {
          this.map.setZoom(15)
        }
      })
    } else if (markersAdded === 1) {
      this.map.setZoom(13)
    }
  }

  // Method to reinitialize map (called from restaurant view controller)
  reinitialize() {
    if (this.map) {
      google.maps.event.trigger(this.map, 'resize')
    } else {
      this.safeInitialize()
    }
  }
}