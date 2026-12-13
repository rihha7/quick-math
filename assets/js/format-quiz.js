import { correctAnswer, question, answerInput, generateQuestion } from "./utils/question-utils";
import { endTimer, timeToString } from "./utils/timer-utils";


(() => {
  window.addEventListener("DOMContentLoaded", () => {
    const params = new URLSearchParams(window.location.search);
    const paramsSize = params.size;
    const dialog = document.getElementById("dialog");

    if (window.location.pathname === "/") {
      if (paramsSize !== 0) window.location.href = "/";
    }

    if (window.location.pathname === "/quiz") {
      if (paramsSize === 0) window.location.href = "/";

      const loadingPercent = document.getElementById("loading-percentage");
      const timerWrapper = document.getElementById("timer-wrapper");
      const instructions = document.getElementById("instructions");
      const footerTopic = document.getElementById("category");
      const categoryInfo = document.getElementById("category-instruction");
      const header = document.getElementById("quiz-header");
      const quiz = document.getElementById("quiz");

      const category = params.get("category");
      footerTopic.textContent = category;

      console.log(instructions)


      let percent = 1;

      const loadIntervalID = setInterval(() => {
        loadingPercent.textContent = `${percent++}%`;
        if (percent === 101) clearInterval(loadIntervalID);
      }, 45);


      let qNum = 1;
      let quizData = [];
      let expected;

      setTimeout(() => {
        // removes the instructions and reveal the quiz question layout
        instructions.classList.add("hidden", "pointer-events-none");
        header.classList.remove("opacity-0", "pointer-events-none");
        quiz.classList.remove("hidden", "pointer-events-none");
        quiz.classList.add("flex");
        categoryInfo.classList.remove("hidden", "pointer-events-none");
        timerWrapper.classList.remove("animate-pulse");
        footerTopic.classList.add("hidden", "pointer-events-none"); 

        dialog.addEventListener("click", e => {
          if (e.target === dialog) dialog.close()
        });
        
        // generate the question for `quizWrapper`
        expected = generateQuestion(qNum);

        // if user presses enter oninput, accept & evaluate if the input contains digits
        answerInput.addEventListener("input", e => {
          const value = e.currentTarget.value;
          if (category === "duration") {
            let currentValue = value.replace(/[^\d:]/g, "");

            if (currentValue.at(-1) === ":" && currentValue.match(/:/g)?.length > 1) currentValue = currentValue.replace(/:$/g, "");

            e.currentTarget.value = currentValue;
          } else {
            e.currentTarget.value = value.replace(/\D/g, "");
          }

          answerInput.addEventListener("keydown", e => {
            if (e.key === "Enter" && value && (category !== "duration" || (!(value.length > 2) || value.includes(":")))) {
              const got = (category === "duration")
                ? value.includes(":")
                  ? value.split(":").map(t => t.padStart(2, "0")).join(":").slice(0, 5)
                  : value.padStart(5, "00:00").slice(0, 5)
                : +value;

              const [seconds, minutes] = endTimer();
              console.log(timeToString(seconds, minutes));

              answerInput.setAttribute("disabled", "true");
              answerInput.classList.add("cursor-not-allowed");

              quizData[qNum - 1] = {number: qNum++, question: question.textContent, expected: expected, got: got, answer: got === expected, seconds: seconds, minutes: minutes, time: timeToString(seconds, minutes)}

              // color feedback (green/red), reveals correct answer if incorrect
              if (got === expected) {
                answerInput.classList.remove("bg-[#dae7f7]");
                answerInput.classList.add("bg-[#9ad6a1]");
              } else {
                answerInput.classList.remove("bg-[#dae7f7]");
                answerInput.classList.add("bg-[#efa6a6]");
                correctAnswer.classList.remove("hidden");
              }

              // generates the next question, or navigates to "/results"
              setTimeout(() => {
                if (qNum <= 10) {
                  expected = generateQuestion(qNum);
                } else {
                  sessionStorage.setItem("param", category);
                  sessionStorage.setItem("quiz-data", JSON.stringify(quizData));
                  window.location.href = "/results";
                }
              }, 1000);
            }
          }, {once: true})
        });
      }, 6000);
    }
  });
})()
