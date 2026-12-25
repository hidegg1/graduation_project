import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="usage-fields"
export default class extends Controller {
  static targets = ["usagePattern", "usageTime", "weeklyCount"]

  connect() {
    this.switchFields()
  }

  switchFields() {
    const pattern = this.usagePatternTarget.value

    this.usageTimeTarget.hidden = pattern !== "daily"
    this.weeklyCountTarget.hidden = pattern !== "weekly"
  }
}
