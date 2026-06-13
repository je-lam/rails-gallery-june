import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["audio", "button"]

  connect() {
    this.updateButton()
    this.audioTarget.addEventListener("play", () => this.updateButton())
    this.audioTarget.addEventListener("pause", () => this.updateButton())
    this.audioTarget.addEventListener("ended", () => this.updateButton())
  }

  toggle() {
    if (this.audioTarget.paused) {
      this.audioTarget.play()
    } else {
      this.audioTarget.pause()
    }
  }

  updateButton() {
    const playing = !this.audioTarget.paused
    this.buttonTarget.textContent = playing ? "⏸" : "▶"
    this.buttonTarget.setAttribute("aria-label", playing ? "Pause audio" : "Play audio")
  }
}
