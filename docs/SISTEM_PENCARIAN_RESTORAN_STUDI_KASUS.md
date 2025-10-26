# Studi Kasus: Sistem Pencarian Restoran dengan Peta dan Booking

## 🎯 Fitur Utama yang Dipilih

**Sistem Pencarian Restoran dengan Peta dan Booking** dipilih sebagai studi kasus karena:

1. **Kompleksitas Teknis Tinggi**: Mengintegrasikan geolocation, mapping, filtering, dan booking
2. **User Experience yang Kaya**: Multi-step journey dengan visual feedback
3. **Teknologi Modern**: Google Maps API, geolocation, real-time filtering
4. **Business Logic Kompleks**: Location-based search, distance calculation, availability checking
5. **Mobile-First Design**: Optimized untuk mobile dengan touch interactions

## 🏗️ Arsitektur Sistem

### 1. **Model-View-Controller (MVC) Pattern**

#### Model Layer
```ruby
# app/models/restaurant.rb
class Restaurant < ApplicationRecord
  # Geocoding untuk koordinat otomatis
  geocoded_by :address
  after_validation :geocode, if: :will_save_change_to_address?

  # Scopes untuk filtering
  scope :by_cuisine, ->(cuisine) { where(cuisine_type: cuisine) if cuisine.present? }
  scope :by_price_range, ->(range) { where(price_range: range) if range.present? }
  scope :with_feature, ->(feature_name) { 
    joins(:restaurant_features).where(restaurant_features: { name: feature_name, active: true }) 
  }
  scope :near_location, ->(lat, lng, radius = 0.45) {
    where(
      latitude: (lat - radius)..(lat + radius),
      longitude: (lng - radius)..(lng + radius)
    ).order(
      Arel.sql("ABS(latitude - #{lat}) + ABS(longitude - #{lng}) ASC")
    )
  }

  # Business logic methods
  def open_now?
    current_time = Time.current
    day_of_week = current_time.strftime("%A").downcase
    hours = send("hours_#{day_of_week}")
    
    return false if hours.blank? || hours.downcase.include?("closed")
    
    if hours.match(/(\d{2}:\d{2})-(\d{2}:\d{2})/)
      open_time = Time.parse($1)
      close_time = Time.parse($2)
      current_time_only = Time.parse(current_time.strftime("%H:%M"))
      current_time_only.between?(open_time, close_time)
    else
      false
    end
  end

  def distance_from_user(user_lat, user_lng)
    return nil unless latitude.present? && longitude.present?
    
    # Simple distance calculation (Manhattan distance)
    (latitude - user_lat).abs + (longitude - user_lng).abs
  end
end
```

#### Controller Layer
```ruby
# app/controllers/restaurants_controller.rb
class RestaurantsController < ApplicationController
  def index
    @restaurants = Restaurant.includes(:reviews, images_attachments: :blob)
    
    # Pencarian berdasarkan teks
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @restaurants = @restaurants.where(
        "name LIKE ? COLLATE NOCASE OR description LIKE ? COLLATE NOCASE OR cuisine_type LIKE ? COLLATE NOCASE OR address LIKE ? COLLATE NOCASE",
        search_term, search_term, search_term, search_term
      )
    end

    # Filter berdasarkan lokasi
    if params[:latitude].present? && params[:longitude].present?
      user_lat = params[:latitude].to_f
      user_lng = params[:longitude].to_f
      
      @restaurants = @restaurants.near_location(user_lat, user_lng)
    end

    # Terapkan filter lainnya
    @restaurants = apply_filters(@restaurants)
    
    # Sorting
    @restaurants = apply_sorting(@restaurants)
    
    # Pagination
    @pagy, @restaurants = pagy(@restaurants, items: 12)
    
    # Data untuk filter
    @cuisine_types = Restaurant.distinct.pluck(:cuisine_type).compact.sort
  end

  private

  def apply_filters(restaurants)
    filter_params = params.permit(:cuisine, :price_range, :min_rating, :min_capacity, 
                                  :wifi, :kid_friendly, :wheelchair_accessible, 
                                  :prayer_room, :halal, :vegan_options, :open_now)

    # Filter berdasarkan fitur
    restaurants = restaurants.with_feature("WiFi") if filter_params[:wifi] == "1"
    restaurants = restaurants.with_feature("Kid Friendly") if filter_params[:kid_friendly] == "1"
    restaurants = restaurants.with_feature("Wheelchair Accessible") if filter_params[:wheelchair_accessible] == "1"
    restaurants = restaurants.with_feature("Prayer Room") if filter_params[:prayer_room] == "1"
    restaurants = restaurants.with_feature("Halal Certified") if filter_params[:halal] == "1"
    
    # Filter "Buka Sekarang"
    if filter_params[:open_now] == "1"
      open_restaurant_ids = Restaurant.all.select(&:open_now?).map(&:id)
      restaurants = restaurants.where(id: open_restaurant_ids)
    end

    restaurants
  end

  def apply_sorting(restaurants)
    case params[:sort]
    when "rating"
      restaurants.joins(:reviews).group("restaurants.id").order("AVG(reviews.rating) DESC")
    when "price_low"
      restaurants.order(:price_range)
    when "price_high"
      restaurants.order(price_range: :desc)
    when "distance"
      # Sorting berdasarkan jarak (jika koordinat tersedia)
      if params[:latitude].present? && params[:longitude].present?
        user_lat = params[:latitude].to_f
        user_lng = params[:longitude].to_f
        restaurants.order(
          Arel.sql("ABS(latitude - #{user_lat}) + ABS(longitude - #{user_lng}) ASC")
        )
      else
        restaurants.order(:name)
      end
    else
      restaurants.order(:name)
    end
  end
end
```

### 2. **Component-Based Architecture**

#### ViewComponent untuk UI Components
```ruby
# app/components/restaurant_card_component.rb
class RestaurantCardComponent < ApplicationComponent
  def initialize(restaurant:, show_favorite: true, show_distance: false, user_location: nil)
    @restaurant = restaurant
    @show_favorite = show_favorite
    @show_distance = show_distance
    @user_location = user_location
  end

  private

  attr_reader :restaurant, :show_favorite, :show_distance, :user_location

  def distance_text
    return nil unless show_distance && user_location.present?
    
    distance = restaurant.distance_from_user(user_location[:lat], user_location[:lng])
    return nil unless distance
    
    if distance < 0.01
      "Sangat dekat"
    elsif distance < 0.1
      "Dekat"
    else
      "#{(distance * 111).round(1)} km"
    end
  end

  def status_badge
    if restaurant.open_now?
      { variant: :success, text: "Buka Sekarang" }
    else
      { variant: :danger, text: "Tutup" }
    end
  end
end
```

#### Template untuk Restaurant Card
```erb
<!-- app/components/restaurant_card_component.html.erb -->
<div class="bg-white rounded-xl shadow-lg overflow-hidden hover:shadow-xl transition-shadow duration-300">
  <!-- Restaurant Image -->
  <div class="aspect-w-16 aspect-h-9 relative">
    <% if restaurant.images.attached? %>
      <%= image_tag restaurant.images.first, 
          alt: restaurant.name,
          class: "w-full h-48 object-cover" %>
    <% else %>
      <div class="w-full h-48 bg-gradient-to-br from-gray-200 to-gray-300 flex items-center justify-center">
        <svg class="w-12 h-12 text-gray-400" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M4 3a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V5a2 2 0 00-2-2H4zm12 12H4l4-8 3 6 2-4 3 6z" clip-rule="evenodd"></path>
        </svg>
      </div>
    <% end %>
    
    <!-- Status Badge -->
    <% status = status_badge %>
    <div class="absolute top-3 right-3">
      <%= ui_badge(variant: status[:variant], size: :sm) do %>
        <span class="w-2 h-2 bg-current rounded-full mr-1"></span>
        <%= status[:text] %>
      <% end %>
    </div>
  </div>

  <!-- Restaurant Info -->
  <div class="p-4">
    <div class="flex justify-between items-start mb-2">
      <h3 class="text-lg font-semibold text-gray-900 truncate">
        <%= restaurant.name %>
      </h3>
      <% if show_favorite %>
        <%= render "restaurants/favorite_button", restaurant: restaurant %>
      <% end %>
    </div>

    <div class="flex items-center mb-2">
      <div class="flex items-center">
        <% 5.times do |i| %>
          <svg class="w-4 h-4 <%= i < restaurant.average_rating.floor ? 'text-yellow-400' : 'text-gray-300' %>" fill="currentColor" viewBox="0 0 20 20">
            <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"></path>
          </svg>
        <% end %>
        <span class="ml-1 text-sm text-gray-600">
          <%= restaurant.average_rating %> (<%= restaurant.total_reviews %>)
        </span>
      </div>
    </div>

    <div class="text-sm text-gray-600 mb-3">
      <p class="truncate"><%= restaurant.cuisine_type %></p>
      <p class="truncate"><%= restaurant.address %></p>
      <% if distance_text %>
        <p class="text-blue-600 font-medium"><%= distance_text %></p>
      <% end %>
    </div>

    <!-- Action Buttons -->
    <div class="flex space-x-2">
      <%= ui_button(
        href: restaurant_path(restaurant),
        variant: :primary,
        size: :sm,
        full_width: true
      ) do %>
        Lihat Detail
      <% end %>
      
      <%= ui_button(
        href: new_restaurant_reservation_path(restaurant),
        variant: :secondary,
        size: :sm,
        full_width: true
      ) do %>
        Buat Reservasi
      <% end %>
    </div>
  </div>
</div>
```

### 3. **JavaScript Architecture dengan Stimulus**

#### Restaurant View Controller
```javascript
// app/javascript/controllers/restaurant_view_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["listView", "mapView", "toggleButton"]

  connect() {
    // Set initial view
    this.showListView()
  }

  showListView() {
    this.listViewTarget.classList.remove("hidden")
    this.mapViewTarget.classList.add("hidden")
    this.updateToggleButton("list")
  }

  showMapView() {
    this.listViewTarget.classList.add("hidden")
    this.mapViewTarget.classList.remove("hidden")
    this.updateToggleButton("map")
  }

  toggleView() {
    if (this.listViewTarget.classList.contains("hidden")) {
      this.showListView()
    } else {
      this.showMapView()
    }
  }

  updateToggleButton(currentView) {
    if (this.hasToggleButtonTarget) {
      if (currentView === "list") {
        this.toggleButtonTarget.innerHTML = `
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7"></path>
          </svg>
          Tampilkan Peta
        `
      } else {
        this.toggleButtonTarget.innerHTML = `
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 10h16M4 14h16M4 18h16"></path>
          </svg>
          Tampilkan Daftar
        `
      }
    }
  }
}
```

#### Google Maps Controller
```javascript
// app/javascript/controllers/google_maps_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["map"]
  static values = { 
    restaurants: Array,
    lat: Number,
    lng: Number,
    name: String
  }

  connect() {
    this.initializeMap()
  }

  initializeMap() {
    if (typeof google === 'undefined') {
      this.loadGoogleMapsScript()
    } else {
      this.createMap()
    }
  }

  loadGoogleMapsScript() {
    const script = document.createElement('script')
    script.src = `https://maps.googleapis.com/maps/api/js?key=${this.getApiKey()}&callback=initMap`
    script.async = true
    script.defer = true
    
    window.initMap = () => this.createMap()
    document.head.appendChild(script)
  }

  createMap() {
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

    if (this.hasRestaurantsValue && this.restaurantsValue.length > 0) {
      this.addRestaurantMarkers()
    } else if (this.hasLatValue && this.hasLngValue) {
      this.addSingleMarker()
    }
  }

  addRestaurantMarkers() {
    const bounds = new google.maps.LatLngBounds()
    const markers = []

    this.restaurantsValue.forEach(restaurant => {
      const position = new google.maps.LatLng(restaurant.latitude, restaurant.longitude)
      
      const marker = new google.maps.Marker({
        position: position,
        map: this.map,
        title: restaurant.name,
        icon: this.getMarkerIcon(restaurant)
      })

      // Info window
      const infoWindow = new google.maps.InfoWindow({
        content: this.createInfoWindowContent(restaurant)
      })

      marker.addListener('click', () => {
        infoWindow.open(this.map, marker)
      })

      markers.push(marker)
      bounds.extend(position)
    })

    // Fit map to show all markers
    if (markers.length > 0) {
      this.map.fitBounds(bounds)
    }
  }

  createInfoWindowContent(restaurant) {
    return `
      <div class="p-2">
        <h3 class="font-semibold text-gray-900 mb-2">${restaurant.name}</h3>
        <div class="text-sm text-gray-600 mb-2">
          <p>${restaurant.cuisine_type}</p>
          <p>${restaurant.address}</p>
        </div>
        <div class="flex items-center mb-2">
          <div class="flex items-center">
            ${this.generateStars(restaurant.rating)}
            <span class="ml-1 text-sm text-gray-600">${restaurant.rating}</span>
          </div>
        </div>
        <div class="flex space-x-2">
          <a href="/restaurants/${restaurant.slug}" 
             class="inline-block px-3 py-1 bg-blue-600 text-white text-xs rounded hover:bg-blue-700">
            Lihat Detail
          </a>
          <a href="/restaurants/${restaurant.slug}/reservations/new" 
             class="inline-block px-3 py-1 bg-orange-600 text-white text-xs rounded hover:bg-orange-700">
            Buat Reservasi
          </a>
        </div>
      </div>
    `
  }

  getMarkerIcon(restaurant) {
    // Custom marker berdasarkan rating
    const color = restaurant.rating >= 4 ? '#10B981' : restaurant.rating >= 3 ? '#F59E0B' : '#EF4444'
    
    return {
      path: google.maps.SymbolPath.CIRCLE,
      fillColor: color,
      fillOpacity: 1,
      strokeColor: '#FFFFFF',
      strokeWeight: 2,
      scale: 8
    }
  }

  generateStars(rating) {
    let stars = ''
    for (let i = 1; i <= 5; i++) {
      const starColor = i <= rating ? '#FCD34D' : '#E5E7EB'
      stars += `<svg class="w-4 h-4" fill="${starColor}" viewBox="0 0 20 20">
        <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"></path>
      </svg>`
    }
    return stars
  }

  getMapCenter() {
    if (this.hasRestaurantsValue && this.restaurantsValue.length > 0) {
      // Center berdasarkan restoran yang ada
      const lat = this.restaurantsValue.reduce((sum, r) => sum + r.latitude, 0) / this.restaurantsValue.length
      const lng = this.restaurantsValue.reduce((sum, r) => sum + r.longitude, 0) / this.restaurantsValue.length
      return { lat, lng }
    } else if (this.hasLatValue && this.hasLngValue) {
      return { lat: this.latValue, lng: this.lngValue }
    } else {
      return { lat: -6.2088, lng: 106.8456 } // Jakarta default
    }
  }

  getApiKey() {
    return document.querySelector('meta[name="google-maps-api-key"]')?.content || ''
  }
}
```

## 🔄 Alur Pencarian dan Booking

### 1. **User Journey Mapping**

```mermaid
graph TD
    A[User membuka aplikasi] --> B[Pilih lokasi atau gunakan GPS]
    B --> C[Masukkan kata kunci pencarian]
    C --> D[Terapkan filter]
    D --> E[Lihat hasil dalam daftar]
    E --> F[Toggle ke tampilan peta]
    F --> G[Klik marker di peta]
    G --> H[Lihat detail restoran]
    H --> I[Klik 'Buat Reservasi']
    I --> J[Pilih tanggal dan waktu]
    J --> K[Konfirmasi reservasi]
    K --> L[Terima konfirmasi]
```

### 2. **Search Flow Implementation**

#### View Template
```erb
<!-- app/views/restaurants/index.html.erb -->
<div class="min-h-screen bg-gray-50">
  <!-- Header dengan Search -->
  <div class="bg-white shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <h1 class="text-3xl font-bold text-gray-900 mb-6">
        Temukan Restoran Terbaik
      </h1>
      
      <!-- Search Bar -->
      <div class="flex flex-col md:flex-row gap-4 mb-6">
        <div class="flex-1">
          <%= form_with url: restaurants_path, method: :get, local: true, class: "relative" do |f| %>
            <%= f.text_field :search, 
                value: params[:search],
                placeholder: "Cari restoran, masakan, atau lokasi...",
                class: "w-full px-4 py-3 pl-10 pr-4 text-gray-900 placeholder-gray-500 bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" %>
            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
              </svg>
            </div>
          <% end %>
        </div>
        
        <!-- Near Me Button -->
        <button id="near-me-button" 
                class="px-6 py-3 bg-orange-600 text-white rounded-lg hover:bg-orange-700 focus:ring-2 focus:ring-orange-500 focus:ring-offset-2 transition-colors duration-200">
          <svg class="w-4 h-4 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
          </svg>
          Dekat Saya
        </button>
      </div>

      <!-- Filter Toggle -->
      <div class="flex items-center justify-between">
        <button onclick="toggleFilters()" 
                class="flex items-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 focus:ring-2 focus:ring-orange-500 focus:ring-offset-2">
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.293A1 1 0 013 6.586V4z"></path>
          </svg>
          Filter Lanjutan
        </button>

        <!-- View Toggle -->
        <div data-controller="restaurant-view" class="flex items-center space-x-2">
          <button data-action="click->restaurant-view#toggleView"
                  data-restaurant-view-target="toggleButton"
                  class="flex items-center px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 focus:ring-2 focus:ring-orange-500 focus:ring-offset-2">
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7"></path>
            </svg>
            Tampilkan Peta
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- Filter Panel -->
  <div id="advanced-filters" class="hidden bg-white border-b border-gray-200">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
      <%= form_with url: restaurants_path, method: :get, local: true, class: "space-y-4" do |f| %>
        <%= f.hidden_field :search, value: params[:search] if params[:search].present? %>
        
        <!-- Filter Grid -->
        <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-4">
          <!-- Cuisine Filter -->
          <div>
            <%= f.label :cuisine, "Jenis Masakan", class: "block text-xs font-medium text-gray-600 mb-1" %>
            <%= f.select :cuisine, options_for_select([['Semua Masakan', '']] + @cuisine_types.map { |c| [c, c] }, params[:cuisine]), 
                {}, { class: "w-full px-3 py-2 text-sm bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-400 focus:border-orange-400" } %>
          </div>

          <!-- Price Filter -->
          <div>
            <%= f.label :price_range, "Harga", class: "block text-xs font-medium text-gray-600 mb-1" %>
            <%= f.select :price_range, options_for_select([
              ['Semua Harga', ''], 
              ['$ - Murah', '$'], 
              ['$$ - Sedang', '$$'], 
              ['$$$ - Mahal', '$$$'], 
              ['$$$$ - Sangat Mahal', '$$$$']
            ], params[:price_range]), 
                {}, { class: "w-full px-3 py-2 text-sm bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-400 focus:border-orange-400" } %>
          </div>

          <!-- Rating Filter -->
          <div>
            <%= f.label :min_rating, "Rating", class: "block text-xs font-medium text-gray-600 mb-1" %>
            <%= f.select :min_rating, options_for_select([
              ['Semua Rating', ''], 
              ['4+ Bintang', '4'], 
              ['3+ Bintang', '3'], 
              ['2+ Bintang', '2']
            ], params[:min_rating]), 
                {}, { class: "w-full px-3 py-2 text-sm bg-white border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-400 focus:border-orange-400" } %>
          </div>

          <!-- Open Now Filter -->
          <div class="flex items-center">
            <%= f.check_box :open_now, { checked: params[:open_now] == "1" }, "1", "0" %>
            <%= f.label :open_now, "Buka Sekarang", class: "ml-2 text-sm text-gray-700" %>
          </div>

          <!-- Halal Filter -->
          <div class="flex items-center">
            <%= f.check_box :halal, { checked: params[:halal] == "1" }, "1", "0" %>
            <%= f.label :halal, "Halal", class: "ml-2 text-sm text-gray-700" %>
          </div>

          <!-- WiFi Filter -->
          <div class="flex items-center">
            <%= f.check_box :wifi, { checked: params[:wifi] == "1" }, "1", "0" %>
            <%= f.label :wifi, "WiFi", class: "ml-2 text-sm text-gray-700" %>
          </div>
        </div>

        <!-- Filter Actions -->
        <div class="flex justify-end space-x-3">
          <%= f.submit "Terapkan Filter", 
              class: "px-4 py-2 bg-orange-600 text-white rounded-lg hover:bg-orange-700 focus:ring-2 focus:ring-orange-500 focus:ring-offset-2" %>
          <%= link_to "Reset", restaurants_path, 
              class: "px-4 py-2 bg-gray-300 text-gray-700 rounded-lg hover:bg-gray-400 focus:ring-2 focus:ring-gray-500 focus:ring-offset-2" %>
        </div>
      <% end %>
    </div>
  </div>

  <!-- Results Section -->
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <!-- Results Header -->
    <div class="flex items-center justify-between mb-6">
      <h2 class="text-xl font-semibold text-gray-900">
        <%= pluralize(@restaurants.count, 'restoran') %> ditemukan
      </h2>
      
      <!-- Sort Options -->
      <%= form_with url: restaurants_path, method: :get, local: true, class: "flex items-center space-x-2" do |f| %>
        <%= f.hidden_field :search, value: params[:search] if params[:search].present? %>
        <%= f.hidden_field :latitude, value: params[:latitude] if params[:latitude].present? %>
        <%= f.hidden_field :longitude, value: params[:longitude] if params[:longitude].present? %>
        
        <%= f.label :sort, "Urutkan:", class: "text-sm font-medium text-gray-700" %>
        <%= f.select :sort, options_for_select([
          ['Nama A-Z', 'name'],
          ['Rating Tertinggi', 'rating'],
          ['Harga Terendah', 'price_low'],
          ['Harga Tertinggi', 'price_high'],
          ['Jarak Terdekat', 'distance']
        ], params[:sort]), 
            {}, { class: "px-3 py-1 text-sm border border-gray-300 rounded-lg focus:ring-2 focus:ring-orange-500 focus:border-orange-500" } %>
      <% end %>
    </div>

    <!-- List View -->
    <div data-restaurant-view-target="listView">
      <% if @restaurants.any? %>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <% @restaurants.each do |restaurant| %>
            <%= render "restaurants/restaurant_card", 
                restaurant: restaurant, 
                show_favorite: true, 
                show_distance: params[:latitude].present?,
                user_location: { lat: params[:latitude], lng: params[:longitude] } %>
          <% end %>
        </div>
        
        <!-- Pagination -->
        <div class="mt-8">
          <%= pagy_nav(@pagy) if @pagy.pages > 1 %>
        </div>
      <% else %>
        <div class="text-center py-12">
          <svg class="w-16 h-16 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
          </svg>
          <h3 class="text-lg font-medium text-gray-900 mb-2">Tidak ada restoran ditemukan</h3>
          <p class="text-gray-500">Coba ubah filter atau kata kunci pencarian Anda</p>
        </div>
      <% end %>
    </div>

    <!-- Map View -->
    <div data-restaurant-view-target="mapView" class="hidden">
      <div class="bg-white rounded-lg shadow-lg overflow-hidden">
        <div class="h-96 bg-gray-200 relative" 
             id="restaurants-map"
             data-controller="google-maps"
             data-google-maps-restaurants-value="<%= @restaurants.map { |r| { 
               name: r.name, 
               latitude: r.latitude, 
               longitude: r.longitude, 
               address: r.address, 
               cuisine_type: r.cuisine_type,
               rating: r.average_rating,
               price_range: r.price_range,
               slug: r.slug
             } }.to_json %>"
             data-google-maps-target="map">
          <!-- Google Maps akan dimuat di sini -->
        </div>
        
        <!-- Map Results Sidebar -->
        <div class="p-4 max-h-96 overflow-y-auto">
          <h3 class="text-lg font-medium text-gray-900 mb-4">
            Restoran di Peta (<%= @restaurants.count %>)
          </h3>
          <div class="space-y-3">
            <% @restaurants.each do |restaurant| %>
              <div class="border border-gray-200 rounded-lg p-3 hover:bg-gray-50 cursor-pointer"
                   onclick="document.querySelector('#restaurant-<%= restaurant.id %>').scrollIntoView()">
                <h4 class="font-medium text-gray-900"><%= restaurant.name %></h4>
                <p class="text-sm text-gray-600"><%= restaurant.cuisine_type %></p>
                <p class="text-sm text-gray-500"><%= restaurant.address %></p>
                <div class="flex items-center mt-2">
                  <div class="flex items-center">
                    <% 5.times do |i| %>
                      <svg class="w-3 h-3 <%= i < restaurant.average_rating.floor ? 'text-yellow-400' : 'text-gray-300' %>" fill="currentColor" viewBox="0 0 20 20">
                        <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"></path>
                      </svg>
                    <% end %>
                    <span class="ml-1 text-xs text-gray-600"><%= restaurant.average_rating %></span>
                  </div>
                </div>
              </div>
            <% end %>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
  // Geolocation functionality
  const nearMeButton = document.getElementById('near-me-button');
  if (nearMeButton) {
    nearMeButton.addEventListener('click', function(e) {
      e.preventDefault();
      
      if (navigator.geolocation) {
        nearMeButton.disabled = true;
        nearMeButton.innerHTML = '<svg class="w-4 h-4 mr-2 animate-spin" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"></path></svg>Mendapatkan lokasi...';
        
        navigator.geolocation.getCurrentPosition(
          (position) => {
            const lat = position.coords.latitude;
            const lng = position.coords.longitude;
            
            const url = new URL(window.location);
            url.searchParams.set('latitude', lat);
            url.searchParams.set('longitude', lng);
            window.location.href = url.toString();
          },
          (error) => {
            console.error('Error getting location:', error);
            alert('Tidak dapat mendapatkan lokasi Anda. Silakan aktifkan layanan lokasi.');
            nearMeButton.disabled = false;
            nearMeButton.innerHTML = '<svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>Dekat Saya';
          }
        );
      } else {
        alert('Geolocation tidak didukung oleh browser ini.');
      }
    });
  }
  
  // Filter toggle functionality
  window.toggleFilters = function() {
    const filters = document.getElementById('advanced-filters');
    filters.classList.toggle('hidden');
  }
</script>
```

## 🎯 Tantangan Teknis dan Solusi

### 1. **Geolocation dan Distance Calculation**

**Tantangan**:
- Akurasi geolocation di mobile
- Perhitungan jarak yang efisien
- Handling permission denied

**Solusi yang Diterapkan**:

```javascript
// Geolocation dengan fallback
navigator.geolocation.getCurrentPosition(
  (position) => {
    const lat = position.coords.latitude;
    const lng = position.coords.longitude;
    
    // Redirect dengan koordinat
    const url = new URL(window.location);
    url.searchParams.set('latitude', lat);
    url.searchParams.set('longitude', lng);
    window.location.href = url.toString();
  },
  (error) => {
    // Fallback ke pencarian manual
    console.error('Geolocation error:', error);
    showLocationInput();
  }
);
```

```ruby
# Distance calculation di model
def distance_from_user(user_lat, user_lng)
  return nil unless latitude.present? && longitude.present?
  
  # Manhattan distance untuk performa
  (latitude - user_lat).abs + (longitude - user_lng).abs
end

# Scope untuk pencarian berdasarkan lokasi
scope :near_location, ->(lat, lng, radius = 0.45) {
  where(
    latitude: (lat - radius)..(lat + radius),
    longitude: (lng - radius)..(lng + radius)
  ).order(
    Arel.sql("ABS(latitude - #{lat}) + ABS(longitude - #{lng}) ASC")
  )
}
```

### 2. **Google Maps Integration**

**Tantangan**:
- API key management
- Performance dengan banyak markers
- Mobile responsiveness

**Solusi yang Diterapkan**:

```javascript
// Lazy loading Google Maps
loadGoogleMapsScript() {
  const script = document.createElement('script')
  script.src = `https://maps.googleapis.com/maps/api/js?key=${this.getApiKey()}&callback=initMap`
  script.async = true
  script.defer = true
  
  window.initMap = () => this.createMap()
  document.head.appendChild(script)
}

// Custom markers berdasarkan rating
getMarkerIcon(restaurant) {
  const color = restaurant.rating >= 4 ? '#10B981' : 
                restaurant.rating >= 3 ? '#F59E0B' : '#EF4444'
  
  return {
    path: google.maps.SymbolPath.CIRCLE,
    fillColor: color,
    fillOpacity: 1,
    strokeColor: '#FFFFFF',
    strokeWeight: 2,
    scale: 8
  }
}
```

### 3. **Real-time Filtering**

**Tantangan**:
- Performance dengan banyak data
- State management untuk filter
- User experience yang smooth

**Solusi yang Diterapkan**:

```ruby
# Efficient filtering dengan scopes
def apply_filters(restaurants)
  filter_params = params.permit(:cuisine, :price_range, :min_rating, :open_now, :halal)
  
  restaurants = restaurants.by_cuisine(filter_params[:cuisine]) if filter_params[:cuisine].present?
  restaurants = restaurants.by_price_range(filter_params[:price_range]) if filter_params[:price_range].present?
  restaurants = restaurants.by_rating(filter_params[:min_rating]) if filter_params[:min_rating].present?
  
  # Open now filter
  if filter_params[:open_now] == "1"
    open_restaurant_ids = Restaurant.all.select(&:open_now?).map(&:id)
    restaurants = restaurants.where(id: open_restaurant_ids)
  end
  
  restaurants
end
```

## 🎨 Pola Desain yang Digunakan

### 1. **Strategy Pattern untuk Filtering**

```ruby
class FilterStrategy
  def self.apply(restaurants, filter_type, value)
    case filter_type
    when :cuisine
      CuisineFilter.new(restaurants, value).apply
    when :price_range
      PriceFilter.new(restaurants, value).apply
    when :rating
      RatingFilter.new(restaurants, value).apply
    when :location
      LocationFilter.new(restaurants, value).apply
    else
      restaurants
    end
  end
end

class CuisineFilter
  def initialize(restaurants, cuisine)
    @restaurants = restaurants
    @cuisine = cuisine
  end

  def apply
    return @restaurants if @cuisine.blank?
    @restaurants.where(cuisine_type: @cuisine)
  end
end
```

### 2. **Observer Pattern untuk Real-time Updates**

```ruby
class Restaurant < ApplicationRecord
  after_save :broadcast_location_update, if: :saved_change_to_latitude?
  
  private
  
  def broadcast_location_update
    ActionCable.server.broadcast(
      "restaurant_updates",
      {
        type: "location_updated",
        restaurant_id: id,
        latitude: latitude,
        longitude: longitude
      }
    )
  end
end
```

### 3. **Factory Pattern untuk Map Markers**

```javascript
class MarkerFactory {
  static createMarker(restaurant, map) {
    const position = new google.maps.LatLng(restaurant.latitude, restaurant.longitude)
    
    return new google.maps.Marker({
      position: position,
      map: map,
      title: restaurant.name,
      icon: this.getMarkerIcon(restaurant)
    })
  }
  
  static getMarkerIcon(restaurant) {
    const color = this.getColorByRating(restaurant.rating)
    
    return {
      path: google.maps.SymbolPath.CIRCLE,
      fillColor: color,
      fillOpacity: 1,
      strokeColor: '#FFFFFF',
      strokeWeight: 2,
      scale: 8
    }
  }
  
  static getColorByRating(rating) {
    if (rating >= 4) return '#10B981'      // Green
    if (rating >= 3) return '#F59E0B'      // Yellow
    return '#EF4444'                        // Red
  }
}
```

## 📊 Diagram Arsitektur

### 1. **Alur Pencarian dan Booking**

```mermaid
graph TD
    A[User membuka aplikasi] --> B[Pilih lokasi atau gunakan GPS]
    B --> C[Masukkan kata kunci pencarian]
    C --> D[Terapkan filter]
    D --> E[Lihat hasil dalam daftar]
    E --> F[Toggle ke tampilan peta]
    F --> G[Klik marker di peta]
    G --> H[Lihat detail restoran]
    H --> I[Klik 'Buat Reservasi']
    I --> J[Pilih tanggal dan waktu]
    J --> K[Konfirmasi reservasi]
    K --> L[Terima konfirmasi]
```

### 2. **Arsitektur Komponen**

```mermaid
graph TB
    subgraph "Frontend Layer"
        UI[ViewComponent UI Components]
        JS[Stimulus Controllers]
        MAP[Google Maps Integration]
    end
    
    subgraph "Controller Layer"
        RC[RestaurantsController]
        SC[SearchController]
        AC[ApplicationController]
    end
    
    subgraph "Model Layer"
        R[Restaurant Model]
        U[User Model]
        RES[Reservation Model]
    end
    
    subgraph "External Services"
        GM[Google Maps API]
        GEO[Geolocation API]
        EMAIL[Email Service]
    end
    
    UI --> JS
    JS --> RC
    RC --> R
    RC --> GM
    JS --> GEO
    RC --> EMAIL
    R --> RES
```

### 3. **Data Flow untuk Pencarian**

```mermaid
sequenceDiagram
    participant U as User
    participant JS as Stimulus Controller
    participant C as RestaurantsController
    participant M as Restaurant Model
    participant GM as Google Maps
    participant DB as Database

    U->>JS: Masukkan kata kunci
    JS->>C: GET /restaurants?search=keyword
    C->>M: Query dengan filter
    M->>DB: SELECT restaurants
    DB-->>M: Return results
    M-->>C: Filtered restaurants
    C-->>JS: HTML response
    JS-->>U: Update UI

    U->>JS: Klik "Dekat Saya"
    JS->>GM: Request geolocation
    GM-->>JS: Return coordinates
    JS->>C: GET /restaurants?lat=x&lng=y
    C->>M: Query by location
    M->>DB: SELECT nearby restaurants
    DB-->>M: Return results
    M-->>C: Sorted by distance
    C-->>JS: HTML response
    JS-->>U: Show nearby restaurants
```

## 🚀 Implementasi Lanjutan

### 1. **Smart Recommendations**

```ruby
class RecommendationEngine
  def self.recommend_for_user(user, limit = 5)
    # Berdasarkan riwayat reservasi
    user_cuisines = user.reservations.joins(:restaurant)
                        .group(:cuisine_type)
                        .order('COUNT(*) DESC')
                        .pluck(:cuisine_type)
    
    # Berdasarkan lokasi
    if user.last_location.present?
      nearby_restaurants = Restaurant.near_location(
        user.last_location[:lat], 
        user.last_location[:lng]
      )
    else
      nearby_restaurants = Restaurant.all
    end
    
    # Combine preferences
    recommendations = nearby_restaurants
                      .where(cuisine_type: user_cuisines)
                      .where.not(id: user.reservations.pluck(:restaurant_id))
                      .limit(limit)
    
    recommendations
  end
end
```

### 2. **Real-time Availability Updates**

```javascript
// WebSocket untuk update ketersediaan real-time
class AvailabilityController extends Controller {
  connect() {
    this.consumer = createConsumer()
    
    this.subscription = this.consumer.subscriptions.create(
      { channel: "AvailabilityChannel" },
      {
        received: (data) => {
          this.handleAvailabilityUpdate(data)
        }
      }
    )
  }
  
  handleAvailabilityUpdate(data) {
    if (data.type === "restaurant_closed") {
      this.showRestaurantClosed(data.restaurant_id)
    } else if (data.type === "capacity_full") {
      this.showCapacityWarning(data.restaurant_id)
    }
  }
}
```

### 3. **Advanced Search dengan Elasticsearch**

```ruby
class RestaurantSearchService
  def self.search(query, filters = {})
    search_params = {
      query: {
        bool: {
          must: [
            {
              multi_match: {
                query: query,
                fields: ['name^2', 'description', 'cuisine_type', 'address']
              }
            }
          ],
          filter: build_filters(filters)
        }
      },
      sort: build_sort(filters[:sort])
    }
    
    Restaurant.__elasticsearch__.search(search_params)
  end
  
  private
  
  def self.build_filters(filters)
    filter_conditions = []
    
    if filters[:cuisine].present?
      filter_conditions << { term: { cuisine_type: filters[:cuisine] } }
    end
    
    if filters[:price_range].present?
      filter_conditions << { term: { price_range: filters[:price_range] } }
    end
    
    if filters[:min_rating].present?
      filter_conditions << { range: { average_rating: { gte: filters[:min_rating] } } }
    end
    
    filter_conditions
  end
end
```

## 🎯 Kesimpulan

Sistem Pencarian Restoran dengan Peta dan Booking ini mengimplementasikan:

1. **Geolocation Integration** - Pencarian berdasarkan lokasi dengan GPS
2. **Google Maps Integration** - Peta interaktif dengan markers custom
3. **Advanced Filtering** - Filter berdasarkan cuisine, harga, rating, fitur
4. **Real-time Updates** - Update ketersediaan secara real-time
5. **Mobile-First Design** - Optimized untuk mobile dengan touch interactions
6. **Smart Recommendations** - Rekomendasi berdasarkan preferensi user

Sistem ini menunjukkan bagaimana modern web applications dapat mengintegrasikan multiple technologies (Rails, Stimulus, Google Maps, Geolocation) untuk menciptakan user experience yang kaya dan interaktif, sambil tetap maintainable dan scalable.

**Key Benefits**:
- **User Experience yang Kaya** - Multi-step journey dengan visual feedback
- **Performance Optimized** - Efficient queries dan lazy loading
- **Mobile-First** - Touch-friendly interactions
- **Real-time Updates** - WebSocket untuk update ketersediaan
- **Scalable Architecture** - Component-based design yang maintainable
