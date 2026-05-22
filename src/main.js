import { getGreeting } from "./greeting.js";

const form = document.getElementById("greeting-form");
const input = document.getElementById("name-input");
const output = document.getElementById("greeting-output");

function updateGreeting() {
  const name = input.value.trim();
  if (name) {
    output.textContent = getGreeting(name, new Date().getHours());
    output.hidden = false;
  } else {
    output.textContent = "";
    output.hidden = true;
  }
}

input.addEventListener("input", updateGreeting);

form.addEventListener("submit", (e) => {
  e.preventDefault();
  updateGreeting();
});

input.focus();
