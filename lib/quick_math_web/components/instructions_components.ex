defmodule QuickMathWeb.InstructionsComponents do
  use Phoenix.Component
  import QuickMathWeb.IconComponents, only: [
    speech_bubble_tail: 1, clock_icon1: 1, warning_icon: 1, checkmark_icon: 1, loading_bar: 1,
  ]

  def instructions_component(assigns) do
    ~H"""
    <section id="instructions" class="font-baloo text-[1.2rem] my-auto pt-20">
      <div class="rounded-xl pt-3 pb-4 px-7 bg-[#B5D0EE] border-[1.5px] relative">
        <.speech_bubble_tail />

        <p class="mb-3.5 text-center font-agbalumo text-2xl ml-7"><u class="underline-offset-3 decoration-3 decoration-dotted tracking-wide">10 timed questions</u>!</p>

        <div class="flex items-center space-x-2.5">
          <.clock_icon1 />
          <p>type your answer as fast as possible!</p>
        </div>

        <div class="flex items-center space-x-2.5">
          <.warning_icon />
          <p>additional info is provided below each question...</p>
        </div>

        <div class="flex items-center space-x-2.5">
          <.checkmark_icon />
          <p>press <mark class="px-2.25 inline-block h-7.5 rounded-sm -mx-px bg-white/40 border-2 border-black/50 [-webkit-text-stroke:0.2px_black] selection:[-webkit-text-color:white] select-none">Enter</mark> to submit and navigate to the next question!</p>
        </div>
      </div>

      <.loading_bar /> 
    </section>
    """
  end
end
