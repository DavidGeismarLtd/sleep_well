import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="mobile-menu"
export default class extends Controller {
  static targets = ["menu", "button"]

  connect() {
    // Initialize mobile menu as hidden
    if (this.hasMenuTarget) {
      this.menuTarget.classList.add("hidden")
    }
  }

  toggle() {
    if (this.hasMenuTarget) {
      this.menuTarget.classList.toggle("hidden")
      
      // Add animation class when showing
      if (!this.menuTarget.classList.contains("hidden")) {
        this.menuTarget.classList.add("animate-slide-down")
      }
    }
  }

  close() {
    if (this.hasMenuTarget) {
      this.menuTarget.classList.add("hidden")
    }
  }
}

