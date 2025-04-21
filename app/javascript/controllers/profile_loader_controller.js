import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="profile-loader"
export default class extends Controller {
  static targets = ["frame"];

  connect() {
    console.log("connected");
  }

  loadProfile() {
    this.frameTarget.src = "/profile";
  }
  unloadProfile() {
    this.frameTarget.innerHTML = "";
  }
}
