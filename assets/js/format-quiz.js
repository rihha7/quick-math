(() => {
  window.addEventListener("DOMContentLoaded", () => {
    const params = new URLSearchParams(window.location.search);
    const paramsSize = params.size;

    if (window.location.pathname === "/") {
      if (paramsSize !== 0) window.location.href = "/";
    }

    if (window.location.pathname === "/quiz") {
      if (paramsSize === 0) window.location.href = "/";

      const timer = document.getElementById("timer");
      const instructions = document.getElementById("instructions");
      const footerTopic = document.getElementById("category");
      const categoryInfo = document.getElementById("category-instruction");
      const header = document.getElementById("quiz-header");
      const quizWrapper = document.getElementById("quiz");

      console.log(quizWrapper)

      footerTopic.textContent = params.get("category");

      setTimeout(() => {
        instructions.classList.add("hidden", "pointer-events-none");
        header.classList.remove("opacity-0", "pointer-events-none");
        quizWrapper.classList.remove("hidden", "pointer-events-none");
        categoryInfo.classList.remove("hidden", "pointer-events-none");
        timer.classList.remove("animate-pulse");
        footerTopic.classList.add("hidden", "pointer-events-none");
      }, 6000);
    }
  });
})()
