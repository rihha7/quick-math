(() => {
  window.addEventListener("DOMContentLoaded", () => {
    if (window.location.pathname === "/results") { 
      const data = JSON.parse(sessionStorage.getItem("quiz-data"));
      if (!data) window.location.replace("/");

      document.getElementById("replay-link").setAttribute("href", `quiz?category=${sessionStorage.getItem("param")}`);
      const template = document.getElementById("result-template");
      const wrapper = document.getElementById("answers-wrapper");
      // quizData[qNum - 1] = {number: qNum++, question: question.textContent, expected: expected, got: value, answer: +value === expected, seconds: seconds, minutes: minutes, time: timeToString(seconds, minutes)}

      let score = 0;
      let totalSeconds = 0;
      let totalMinutes = 0;

      data.forEach(qna => {
        const clone = template.content.cloneNode(true);

        const incorrectAnswer = clone.getElementById("incorrect-answer");
        const expectedAnswer = clone.getElementById("expected-answer");

        clone.getElementById("question-number").textContent = `Q${qna.number}`;
        clone.getElementById("question").textContent = qna.question;
        if (qna.answer) {
          score += 1;
        } else {
          incorrectAnswer.textContent = qna.got;
          incorrectAnswer.classList.remove("hidden", "pointer-events-none");
        }
        expectedAnswer.textContent = qna.expected;
        clone.getElementById("time").textContent = qna.time;

        totalSeconds += qna.seconds, totalMinutes += totalMinutes;
        wrapper.appendChild(clone);
      });


      document.getElementById("quiz-percentage").textContent = `${score / 10 * 100}%`;
      document.getElementById("quiz-score").textContent += `${score}/10!`

      const averageTime = Math.round((totalSeconds + (totalMinutes * 60)) / 10);
      const avgTimeElem = document.getElementById("average-time");
      avgTimeElem.textContent = Math.trunc(averageTime / 60) ? `${Math.trunc(averageTime / 60)}m` : "";
      avgTimeElem.textContent += `${averageTime % 60}s`;
    }
  })
})()
