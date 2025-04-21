import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="inline-edit"
export default class extends Controller {
  static targets = ["display", "input", "form"];
  static values = {};

  connect() {}

  edit() {
    this.displayTarget.classList.add("hidden");
    this.inputTarget.classList.remove("hidden");
    this.inputTarget.value = this.displayTarget.textContent;
    this.inputTarget.focus();
  }

  blur() {
    this.displayTarget.classList.remove("hidden");
    this.inputTarget.classList.add("hidden");
    if (
      this.formTarget &&
      this.displayTarget.textContent !== this.inputTarget.value
    ) {
      this.formTarget.requestSubmit();
    }
  }
}
