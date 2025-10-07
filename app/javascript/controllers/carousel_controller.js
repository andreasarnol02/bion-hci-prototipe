import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["slide", "dot", "counter"]

  connect() {
    this.currentIndex = 0
    this.totalSlides = this.slideTargets.length
    this.updateCounter()
  }

  next() {
    this.currentIndex = (this.currentIndex + 1) % this.totalSlides
    this.showSlide(this.currentIndex)
  }

  previous() {
    this.currentIndex = (this.currentIndex - 1 + this.totalSlides) % this.totalSlides
    this.showSlide(this.currentIndex)
  }

  goToSlide(event) {
    const index = parseInt(event.currentTarget.dataset.index)
    this.currentIndex = index
    this.showSlide(index)
  }

  showSlide(index) {
    // Hide all slides
    this.slideTargets.forEach((slide, i) => {
      if (i === index) {
        slide.classList.remove("hidden")
        slide.classList.add("block")
      } else {
        slide.classList.remove("block")
        slide.classList.add("hidden")
      }
    })

    // Update dots
    this.dotTargets.forEach((dot, i) => {
      if (i === index) {
        dot.classList.add("bg-opacity-100")
        dot.classList.remove("bg-opacity-50")
      } else {
        dot.classList.remove("bg-opacity-100")
        dot.classList.add("bg-opacity-50")
      }
    })

    this.updateCounter()
  }

  updateCounter() {
    if (this.hasCounterTarget) {
      this.counterTarget.textContent = this.currentIndex + 1
    }
  }
}
