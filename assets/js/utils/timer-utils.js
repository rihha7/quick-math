export const timer = document.getElementById("timer");

let seconds = 0, minutes = 0;
let intervalID;

export const timeToString = (s, m) => `${m.toString().padStart(2, "0")}:${s.toString().padStart(2, "0")}`;

export const endTimer = () => {
  setTimeout(() => timer.textContent = "00:00", 1200);
  const currentSeconds = seconds, currentMinutes = minutes;
  seconds = 0, minutes = 0;
  clearTimeout(intervalID); 
  return [currentSeconds, currentMinutes];
};

export const startTimer = () => {
  intervalID = setInterval(() => {
    seconds++;
    if (seconds === 60) seconds = 0, minutes++;
    if (minutes === 5) endTimer(intervalID);
    timer.textContent = timeToString(seconds, minutes);
  }, 1000);
};

