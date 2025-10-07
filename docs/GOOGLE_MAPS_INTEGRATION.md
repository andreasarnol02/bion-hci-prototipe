# Google Maps Integration Guide

## Overview
The application now includes full Google Maps integration for:
- **Restaurant Location Maps**: Interactive maps on individual restaurant pages
- **Multi-Restaurant Maps**: Map view on the restaurant search page with multiple markers
- **Location-Based Search**: "Near Me" functionality using geolocation

## Features

### 🗺️ **Interactive Maps**
- **Custom Markers**: Styled markers for restaurants with info windows
- **Responsive Design**: Maps adapt to different screen sizes
- **Smooth Interactions**: Click markers to see restaurant details
- **Auto-Fitting**: Multiple restaurants automatically fit in view

### 📍 **Location Features**
- **Get Directions**: Direct integration with Google Maps navigation
- **View on Maps**: Open restaurant location in Google Maps app/website
- **Copy Address**: One-click address copying
- **Geolocation**: "Near Me" button for location-based search

### 🎛️ **View Controls**
- **List/Map Toggle**: Switch between list and map views
- **Responsive Layout**: Works on desktop, tablet, and mobile
- **Smooth Transitions**: Animated view switching

## Setup Instructions

### 1. Get Google Maps API Key
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select an existing one
3. Enable the **Maps JavaScript API**
4. Create credentials (API Key)
5. Restrict the API key to your domain for security

### 2. Configure the API Key

#### Option A: Rails Credentials (Recommended for Production)
```bash
rails credentials:edit
```
Add:
```yaml
google_maps_api_key: YOUR_ACTUAL_API_KEY_HERE
```

#### Option B: Environment Variable (Good for Development)
```bash
export GOOGLE_MAPS_API_KEY=YOUR_ACTUAL_API_KEY_HERE
```

### 3. API Key Restrictions (Security)
For production, restrict your API key to:
- **Application restrictions**: HTTP referrers
- **Website restrictions**: Add your domain (e.g., `hci.andreasarnol.com/*`)
- **API restrictions**: Maps JavaScript API

## Google Maps Free Tier

Google Maps offers a generous free tier:
- **$200 monthly credit** (covers ~28,000 map loads)
- **Maps JavaScript API**: $7 per 1,000 loads after free tier
- **Directions API**: $5 per 1,000 requests after free tier

For most applications, the free tier is sufficient.

## Technical Implementation

### Stimulus Controllers
- **`google_maps_controller.js`**: Handles map initialization and markers
- **`restaurant_view_controller.js`**: Manages list/map view switching
- **`carousel_controller.js`**: Image carousel functionality

### Map Features
- **Single Restaurant**: Shows individual restaurant with custom marker
- **Multiple Restaurants**: Shows all restaurants with info windows
- **Auto-Bounds**: Automatically fits all markers in view
- **Custom Styling**: Branded markers and info windows

### Responsive Design
- **Mobile-First**: Maps work perfectly on mobile devices
- **Touch-Friendly**: Optimized for touch interactions
- **Performance**: Lazy loading and efficient rendering

## Usage Examples

### Restaurant Search Page
```erb
<!-- Map view with multiple restaurants -->
<div data-controller="google-maps"
     data-google-maps-restaurants-value="<%= restaurants_json %>"
     data-google-maps-target="map">
</div>
```

### Individual Restaurant Page
```erb
<!-- Single restaurant map -->
<div data-controller="google-maps"
     data-google-maps-lat-value="<%= restaurant.latitude %>"
     data-google-maps-lng-value="<%= restaurant.longitude %>"
     data-google-maps-name-value="<%= restaurant.name %>"
     data-google-maps-target="map">
</div>
```

## Troubleshooting

### Common Issues
1. **Maps not loading**: Check API key configuration
2. **Blank map**: Verify API key has Maps JavaScript API enabled
3. **Markers not showing**: Check restaurant latitude/longitude data
4. **Console errors**: Check browser console for detailed error messages

### Development Testing
Without an API key, maps will show a development watermark but still function for testing the UI/UX.

## Browser Support
- **Chrome**: Full support
- **Firefox**: Full support  
- **Safari**: Full support
- **Edge**: Full support
- **Mobile browsers**: Full support with touch gestures

## Performance Considerations
- Maps are lazy-loaded when switching to map view
- Markers are efficiently clustered for large datasets
- Images are optimized for fast loading
- Responsive breakpoints ensure smooth mobile experience
