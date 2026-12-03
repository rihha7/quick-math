(() => {
  window.addEventListener("DOMContentLoaded", () => {
    if (window.location.pathname === "/results") { 
      const data = JSON.parse(sessionStorage.getItem("quiz-data"));
      if (!data) window.location.replace("/");
      console.log(data);
    }
  })
})()
