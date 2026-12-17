defmodule QuickMathWeb.QuizComponents do
  use Phoenix.Component

  def exit_btn(assigns) do
    ~H"""
    <button onclick="document.getElementById('dialog').showModal(); document.getElementById('close-dialog').focus()" class="bg-black block rounded-[3px] text-white px-3 pb-3 pt-4 uppercase cursor-pointer leading-0">exit</button>
    """
  end


  def exit_dialog(assigns) do
   ~H"""
    <dialog id="dialog" class="border-[1.5px] shadow-[3.5px_3.5px_0_black] w-110 h-39 z-1 top-1/2 -translate-y-1/2 left-1/2 -translate-x-1/2 bg-blue-200 backdrop:backdrop-blur-[1.5px]">
      <div class="flex flex-col border items-center justify-center space-y-4 h-full">
        <h3 class="text-xl">are you sure you want to leave?</h3>
        <div class="flex items-center space-x-8 w-fit mx-auto">
          <a href="/" class="px-3 ease-hover hover:shadow-none hover:bg-black hover:text-white shadow-[2px_2px_0_black] pb-px pt-0.5 border-black border-[1.5px] focus:underline bg-red-200">yes</a>
          <button id="close-dialog" onclick="document.getElementById('dialog').close();" class="cursor-pointer px-3 ease-hover hover:shadow-none hover:bg-black hover:text-white shadow-[2px_2px_0_black] pb-px pt-0.5 border-black border-[1.5px] focus:underline bg-green-300">no</button>
        </div>
      </div>
    </dialog>
    """
  end


  def answer_input(assigns) do
    ~H"""
    <input type="text" class="border-[1.5px] bg-[#dae7f7] tracking-wider p-2 text-xl w-25 shadow-[3px_3px_black] rounded-xs focus:outline-none text-center font-black placeholder:font-baloo placeholder:text-2xl" maxlength="6" placeholder="£0.00" />
    """
  end


  def quiz_footer(assigns) do
    ~H"""
    <section id="quiz-footer" class="mt-auto w-full flex justify-between text-sm tracking-widest items-center">
      <!-- left -->
      <div id="timer-wrapper" class="mt-1 flex items-center space-x-1.5 animate-pulse">
        <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.2" stroke="currentColor" class="size-5"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z" /></svg>
        <p id="timer">00:00</p>
      </div>

      <!-- right -->
      <div id="category-instruction" class="hidden pointer-events-none"></div>
      <div id="category" class="bg-black text-white rounded-xs pt-0.5 pb-px text-[0.8rem] px-2 uppercase">param</div>
    </section>
    """
  end
end
