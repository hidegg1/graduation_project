import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="usage-fields"
export default class extends Controller {
  static targets = ["usagePattern", "usageTime", "weeklyCount", "useMorning", "useNight", "weeklyCountSelect"]

  connect() {
    this.switchFields()
  }

  switchFields() {
    const pattern = this.usagePatternTarget.value

    this.usageTimeTarget.hidden = pattern !== "daily"
    this.weeklyCountTarget.hidden = pattern !== "weekly"
  }

  // 選んだ種類の初期値（option の data 属性）を、使い方の欄に入れる
  applyDefaults(event) {
    if (event.target.value === "") return

    const defaults = event.target.selectedOptions[0].dataset

    this.useMorningTarget.checked = defaults.useMorning === "true"
    this.useNightTarget.checked = defaults.useNight === "true"
    this.usagePatternTarget.value = defaults.usagePattern
    this.weeklyCountSelectTarget.value = defaults.weeklyCount ?? ""
    this.switchFields()
  }
}
