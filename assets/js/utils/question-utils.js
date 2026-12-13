import { startTimer, timeToString } from "./timer-utils";

const params = new URLSearchParams(window.location.search); 
const category = params.get("category");

const questionCount = document.getElementById("question-count");
const questionNo = document.getElementById("question-number");
const questionInfo = document.getElementById("question-info");
const answerLabel = document.getElementById("input-label");
export const question = document.getElementById("question");
export const answerInput = document.querySelector("input[type='text']");
export const correctAnswer = document.getElementById("correct-answer");
const instruction = document.getElementById("category-instruction");

let expected;

/* helpers */
const generateRandNo = (max, min = 0) => Math.floor(Math.random() * (max - min + 1)) + min;
const yrIsLeap = year => year % 400 === 0 || (year % 4 === 0 && year % 100 !== 0);
const getOrdinal = n => {
  return (n % 10 === 1 && n % 100 !== 11) ?`${n}st`
          : (n % 10 === 2 && n % 100 !== 12) ? `${n}nd`
          : (n % 10 === 3 && n % 100 !== 13) ? `${n}rd`
          : `${n}th`;
};
const months = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"];
const current = new Date();


export const generateQuestion = questionNum => {
  startTimer();
  answerInput.classList.add("bg-[#dae7f7]");
  answerInput.classList.remove("bg-[#9ad6a1]", "bg-[#efa6a6]", "cursor-not-allowed");
  answerInput.removeAttribute("disabled", "true");
  correctAnswer.classList.add("hidden");
  question.textContent = "";
  answerInput.value = "";
  answerInput.focus();

  questionCount.textContent = `${questionNum}/10`;
  questionNo.textContent = `Q${questionNum}`;

  if (category === "duration") {
    questionInfo.textContent = "expected time in minutes ≥ 1 (24-hour format)";
    answerInput.placeholder = "00:00";
    answerInput.setAttribute("maxlength", "5");
    answerLabel.textContent = "HH:MM";
    const [hoursStart, minutesStart] = [generateRandNo(23), generateRandNo(59)];
    let [hoursEnd, minutesEnd] = [generateRandNo(23), generateRandNo(59)];

    while (hoursStart === hoursEnd && minutesStart === minutesEnd) {
      [hoursEnd, minutesEnd] = [generateRandNo(23), generateRandNo(59)];
    }

    let expectedHours = (hoursEnd >= hoursStart) ? hoursEnd - hoursStart : 24 - (hoursStart - hoursEnd);
    let expectedMinutes;
    if (minutesEnd >= minutesStart) {
      expectedMinutes = minutesEnd - minutesStart;
    } else {
      expectedHours = (expectedHours - 1 + 24) % 24;
      expectedMinutes = 60 - (minutesStart - minutesEnd);
    }

    const expected = timeToString(expectedMinutes, expectedHours);

    question.textContent = `What is the duration between ${timeToString(minutesStart, hoursStart)} and ${timeToString(minutesEnd, hoursEnd)}?`;
    instruction.textContent = "enter the duration in HH:MM";
    correctAnswer.textContent = `It would be ${expectedHours === 0 ? "" : expectedHours + (expectedHours > 1 ? " hours" : " hour")}${expectedMinutes === 0 ? "" : (expectedHours === 0 ? "" : " and ") + expectedMinutes + (expectedMinutes > 1 ? " minutes" : " minute")}!`;

    return expected;    
  }


  if (category === "age") {
    questionInfo.textContent = "expected age ≥ 1";
    answerInput.setAttribute("maxlength", "3"); // current max = 2026 - 1870 = 156, maxlength = 3 digits
    answerInput.placeholder = "00";
    answerLabel.textContent = "years";

    const randomDayinYear = generateRandNo(366);
    let year = generateRandNo(2025, 1870);

    if (randomDayinYear === 366) {
      do {
        year = generateRandNo(2025, 1870);
      } while (!yrIsLeap(year));
    }

    const birthday = new Date(year, 0, randomDayinYear);
    const [currentDate, birthDate] = [current.getDate(), birthday.getDate()];
    const [currentMonth, birthMonth] = [current.getMonth(), birthday.getMonth()];
    const [currentYear, birthYear] = [current.getFullYear(), birthday.getFullYear()];

    expected = currentYear - birthYear;
    if (birthMonth > currentMonth || (birthMonth === currentMonth && birthDate > currentDate)) expected -= 1;
    /* 5rd dec 1977 --> 30th nov 2026 (dec >= nov && 5 ) === 1 year, not 2. Don't -1 if on birthday. */

    question.textContent = `How old would I be if i was born on the ${getOrdinal(birthDate)} ${months[birthMonth]} ${birthYear}?`;
    instruction.textContent = `calculate my age!`;
    correctAnswer.textContent = `I would be ${expected} years old!`;
  }

  return expected;
};
