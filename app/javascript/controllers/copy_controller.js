import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["source", "button"]
  static values = {
    successDuration: { type: Number, default: 2000 },
    text: String,
    originalColor: { type: String, default: "blue" }
  }

  copy(event) {
    event.preventDefault()

    // Get text either from the text value or from source target
    const text = this.hasTextValue ? this.textValue : this.sourceTarget.textContent
    const button = event.currentTarget || this.buttonTarget
    const originalContent = button.innerHTML
    const originalColorClass = this.originalColorValue

    navigator.clipboard.writeText(text).then(() => {
      // Success feedback
      button.innerHTML = `
        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
        </svg>
        Copied!
      `
      button.classList.remove(`bg-${originalColorClass}-600`, `hover:bg-${originalColorClass}-700`)
      button.classList.add('bg-green-600', 'hover:bg-green-700')

      // Reset after duration
      setTimeout(() => {
        button.innerHTML = originalContent
        button.classList.remove('bg-green-600', 'hover:bg-green-700')
        button.classList.add(`bg-${originalColorClass}-600`, `hover:bg-${originalColorClass}-700`)
      }, this.successDurationValue)
    }).catch(err => {
      console.error('Failed to copy text: ', err)
      alert('Failed to copy to clipboard')
    })
  }
}
