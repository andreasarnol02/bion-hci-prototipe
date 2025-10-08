import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="thumbnail-carousel"
export default class extends Controller {
  static targets = ["container", "thumbnail", "indicator", "leftArrow", "rightArrow"]

  connect() {
    this.currentIndex = 0
    this.updateArrowVisibility()
    this.highlightThumbnail(0)
  }

  selectImage(event) {
    const index = parseInt(event.currentTarget.dataset.index)
    this.currentIndex = index
    
    // Update main carousel if it exists
    const mainCarousel = document.querySelector('[data-controller="carousel"]')
    if (mainCarousel && window.Stimulus) {
      const carouselController = window.Stimulus.getControllerForElementAndIdentifier(mainCarousel, 'carousel')
      if (carouselController && carouselController.goToSlide) {
        carouselController.goToSlide(index)
      }
    }
    
    this.highlightThumbnail(index)
    this.scrollToThumbnail(index)
  }

  scrollLeft() {
    const container = this.containerTarget
    const scrollAmount = container.clientWidth * 0.8
    container.scrollBy({
      left: -scrollAmount,
      behavior: 'smooth'
    })
    
    setTimeout(() => {
      this.updateArrowVisibility()
    }, 300)
  }

  scrollRight() {
    const container = this.containerTarget
    const scrollAmount = container.clientWidth * 0.8
    container.scrollBy({
      left: scrollAmount,
      behavior: 'smooth'
    })
    
    setTimeout(() => {
      this.updateArrowVisibility()
    }, 300)
  }

  openLightbox() {
    // Create a simple lightbox modal
    const lightbox = this.createLightbox()
    document.body.appendChild(lightbox)
    
    // Show with animation
    setTimeout(() => {
      lightbox.classList.remove('opacity-0')
      lightbox.classList.add('opacity-100')
    }, 50)
  }

  highlightThumbnail(index) {
    // Remove highlight from all thumbnails
    this.thumbnailTargets.forEach((thumbnail, i) => {
      const indicator = thumbnail.querySelector('[data-thumbnail-carousel-target="indicator"]')
      if (i === index) {
        thumbnail.classList.add('ring-4', 'ring-orange-500', 'ring-opacity-75')
        if (indicator) {
          indicator.classList.remove('opacity-0')
          indicator.classList.add('opacity-100')
        }
      } else {
        thumbnail.classList.remove('ring-4', 'ring-orange-500', 'ring-opacity-75')
        if (indicator) {
          indicator.classList.remove('opacity-100')
          indicator.classList.add('opacity-0')
        }
      }
    })
  }

  scrollToThumbnail(index) {
    const thumbnail = this.thumbnailTargets[index]
    if (thumbnail) {
      const container = this.containerTarget
      const thumbnailRect = thumbnail.getBoundingClientRect()
      const containerRect = container.getBoundingClientRect()
      
      if (thumbnailRect.left < containerRect.left || thumbnailRect.right > containerRect.right) {
        thumbnail.scrollIntoView({
          behavior: 'smooth',
          block: 'nearest',
          inline: 'center'
        })
      }
    }
  }

  updateArrowVisibility() {
    const container = this.containerTarget
    const isScrollable = container.scrollWidth > container.clientWidth
    
    if (isScrollable) {
      const isAtStart = container.scrollLeft <= 10
      const isAtEnd = container.scrollLeft >= container.scrollWidth - container.clientWidth - 10
      
      this.leftArrowTarget.style.opacity = isAtStart ? '0.3' : '1'
      this.rightArrowTarget.style.opacity = isAtEnd ? '0.3' : '1'
      
      this.leftArrowTarget.style.pointerEvents = isAtStart ? 'none' : 'auto'
      this.rightArrowTarget.style.pointerEvents = isAtEnd ? 'none' : 'auto'
    } else {
      this.leftArrowTarget.style.display = 'none'
      this.rightArrowTarget.style.display = 'none'
    }
  }

  createLightbox() {
    const lightbox = document.createElement('div')
    lightbox.className = 'fixed inset-0 z-50 bg-black bg-opacity-90 flex items-center justify-center opacity-0 transition-opacity duration-300'
    
    // Get all restaurant images
    const images = Array.from(this.thumbnailTargets).map(thumbnail => {
      const img = thumbnail.querySelector('img')
      return {
        src: img.src,
        alt: img.alt
      }
    })
    
    lightbox.innerHTML = `
      <div class="relative max-w-7xl max-h-full p-4">
        <!-- Close Button -->
        <button class="absolute top-4 right-4 z-10 bg-black bg-opacity-50 text-white p-3 rounded-full hover:bg-opacity-70 transition-all duration-200">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
          </svg>
        </button>
        
        <!-- Image Container -->
        <div class="relative">
          <img src="${images[this.currentIndex].src}" 
               alt="${images[this.currentIndex].alt}"
               class="max-w-full max-h-[80vh] object-contain rounded-lg shadow-2xl">
          
          ${images.length > 1 ? `
            <!-- Navigation -->
            <button class="absolute left-4 top-1/2 transform -translate-y-1/2 bg-black bg-opacity-50 text-white p-3 rounded-full hover:bg-opacity-70 transition-all duration-200">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
              </svg>
            </button>
            <button class="absolute right-4 top-1/2 transform -translate-y-1/2 bg-black bg-opacity-50 text-white p-3 rounded-full hover:bg-opacity-70 transition-all duration-200">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
              </svg>
            </button>
            
            <!-- Counter -->
            <div class="absolute bottom-4 left-1/2 transform -translate-x-1/2 bg-black bg-opacity-50 text-white px-4 py-2 rounded-full">
              ${this.currentIndex + 1} / ${images.length}
            </div>
          ` : ''}
        </div>
      </div>
    `
    
    // Add event listeners
    const closeButton = lightbox.querySelector('button')
    closeButton.addEventListener('click', () => this.closeLightbox(lightbox))
    
    // Close on backdrop click
    lightbox.addEventListener('click', (e) => {
      if (e.target === lightbox) {
        this.closeLightbox(lightbox)
      }
    })
    
    // Close on escape key
    const handleEscape = (e) => {
      if (e.key === 'Escape') {
        this.closeLightbox(lightbox)
        document.removeEventListener('keydown', handleEscape)
      }
    }
    document.addEventListener('keydown', handleEscape)
    
    return lightbox
  }

  closeLightbox(lightbox) {
    lightbox.classList.remove('opacity-100')
    lightbox.classList.add('opacity-0')
    
    setTimeout(() => {
      if (lightbox.parentNode) {
        lightbox.parentNode.removeChild(lightbox)
      }
    }, 300)
  }
}
