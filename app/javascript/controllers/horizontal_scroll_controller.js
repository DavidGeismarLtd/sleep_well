import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "track", "card", "prevButton", "nextButton", "indicator"]

  connect() {
    this.currentIndex = 0
    this.updateButtons()
    this.setupTouchHandling()
  }

  setupTouchHandling() {
    if (!this.hasTrackTarget) return

    let startX = 0
    let scrollLeft = 0

    this.trackTarget.addEventListener('touchstart', (e) => {
      startX = e.touches[0].pageX - this.trackTarget.offsetLeft
      scrollLeft = this.trackTarget.scrollLeft
    })

    this.trackTarget.addEventListener('touchmove', (e) => {
      const x = e.touches[0].pageX - this.trackTarget.offsetLeft
      const walk = (x - startX) * 2
      this.trackTarget.scrollLeft = scrollLeft - walk
    })

    // Update current index based on scroll position
    this.trackTarget.addEventListener('scroll', () => {
      this.updateIndicators()
    })
  }

  next() {
    if (this.currentIndex < this.cardTargets.length - 1) {
      this.currentIndex++
      this.scrollToCard(this.currentIndex)
    }
  }

  prev() {
    if (this.currentIndex > 0) {
      this.currentIndex--
      this.scrollToCard(this.currentIndex)
    }
  }

  scrollToCard(index) {
    const card = this.cardTargets[index]
    if (card) {
      card.scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'center' })
      this.updateButtons()
      this.updateIndicators()
    }
  }

  updateButtons() {
    if (this.hasPrevButtonTarget) {
      this.prevButtonTarget.disabled = this.currentIndex === 0
      this.prevButtonTarget.classList.toggle('opacity-30', this.currentIndex === 0)
    }

    if (this.hasNextButtonTarget) {
      this.nextButtonTarget.disabled = this.currentIndex === this.cardTargets.length - 1
      this.nextButtonTarget.classList.toggle('opacity-30', this.currentIndex === this.cardTargets.length - 1)
    }
  }

  updateIndicators() {
    if (!this.hasIndicatorTarget) return

    // Calculate which card is most visible
    const containerRect = this.trackTarget.getBoundingClientRect()
    const containerCenter = containerRect.left + containerRect.width / 2

    let closestIndex = 0
    let closestDistance = Infinity

    this.cardTargets.forEach((card, index) => {
      const cardRect = card.getBoundingClientRect()
      const cardCenter = cardRect.left + cardRect.width / 2
      const distance = Math.abs(containerCenter - cardCenter)

      if (distance < closestDistance) {
        closestDistance = distance
        closestIndex = index
      }
    })

    this.currentIndex = closestIndex

    // Update indicator dots
    this.indicatorTargets.forEach((indicator, index) => {
      if (index === closestIndex) {
        indicator.classList.add('bg-white')
        indicator.classList.remove('bg-gray-600')
      } else {
        indicator.classList.remove('bg-white')
        indicator.classList.add('bg-gray-600')
      }
    })

    this.updateButtons()
  }

  goToCard(event) {
    const index = parseInt(event.currentTarget.dataset.index)
    this.currentIndex = index
    this.scrollToCard(index)
  }
}

