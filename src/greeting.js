export function getGreeting(name, hours) {
  let salutation;
  if (hours >= 5 && hours < 12) {
    salutation = "Good morning";
  } else if (hours >= 12 && hours < 18) {
    salutation = "Good afternoon";
  } else {
    salutation = "Good evening";
  }
  return `${salutation}, ${name}!`;
}
