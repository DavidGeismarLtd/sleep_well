import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["navbar", "section", "card"]
  static values = {
    threshold: { type: Number, default: 100 }
  }

  connect() {
    this.lastScrollY = window.scrollY
    this.ticking = false
    this.setupIntersectionObserver()
    this.handleScroll()
  }

  disconnect() {
    if (this.observer) {
      this.observer.disconnect()
    }
  }

  setupIntersectionObserver() {
    const options = {
      root: null,
      rootMargin: "0px 0px -100px 0px",
      threshold: 0.1
    }

    this.observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add("is-visible")
        }
      })
    }, options)

    // Observe all sections
    this.sectionTargets.forEach(section => {
      this.observer.observe(section)
    })

    // Observe all cards with staggered delay
    this.cardTargets.forEach((card, index) => {
      card.style.transitionDelay = `${index * 100}ms`
      this.observer.observe(card)
    })
  }

  handleScroll() {
    if (!this.ticking) {
      window.requestAnimationFrame(() => {
        this.updateNavbar()
        this.ticking = false
      })
      this.ticking = true
    }
  }

  updateNavbar() {
    const scrollY = window.scrollY
    const scrollingDown = scrollY > this.lastScrollY
    const pastThreshold = scrollY > this.thresholdValue

    if (this.hasNavbarTarget) {
      if (pastThreshold && scrollingDown) {
        // Scrolling down past threshold - hide navbar
        this.navbarTarget.classList.add("navbar-hidden")
        this.navbarTarget.classList.remove("navbar-visible")
      } else if (!scrollingDown || scrollY < 50) {
        // Scrolling up or near top - show navbar
        this.navbarTarget.classList.remove("navbar-hidden")
        this.navbarTarget.classList.add("navbar-visible")
      }

      // Add background when scrolled
      if (scrollY > 50) {
        this.navbarTarget.classList.add("navbar-scrolled")
      } else {
        this.navbarTarget.classList.remove("navbar-scrolled")
      }
    }

    this.lastScrollY = scrollY
  }

  onScroll() {
    this.handleScroll()
  }
}

