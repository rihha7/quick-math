defmodule QuickMathWeb.PageHTML do
  @moduledoc """
  This module contains pages rendered by PageController.

  See the `page_html` directory for all templates available.
  """
  use QuickMathWeb, :html

  embed_templates "page_html/*"

  def heading(assigns) do
    ~H"""
    <section class="mb-8 mt-10 relative border-[1.5px] bg-[#B5D0EE] rounded-sm shadow-[5px_5px_0_#000000] pt-5 max-[764px]:pt-3.5 pb-2.75 px-6 select-none">
      <span class="max-[764px]:hidden absolute top-8.25 left-42 text-gray-700 color-[#8EB9D9] text-xl">✦</span>
      <span class="max-[764px]:hidden absolute top-8 right-41 text-gray-700 color-[#8EB9D9] text-xl">✦</span>
      <h1 class="max-[764px]:text-[2.6rem]/12 text-5xl font-alfa uppercase text-[#8EB9D9] hover:text-[#9ad6a1] text-shadow-[4px_4px_0_#000000] max-[764px]:text-shadow-[3px_3px_0_#000000] [-webkit-text-stroke:0.1px_#000000] mx-auto w-fit text-center">test your</h1>
      <h1 class="max-[764px]:mt-0 mt-3 text-[2.6rem]/12 font-alfa uppercase text-[#8EB9D9] hover:text-[#CBB5E2] text-shadow-[3px_3px_0_#000000] [-webkit-text-stroke:0.1px_#000000] mx-auto w-min whitespace-nowrap text-center">real-world <span class="max-[764px]:block"></span>math skills</h1>
    </section>
    """
  end


  attr :name, :string, default: "error"
  attr :hint, :string, default: "not done yet"
  attr :topic, :string, default: "calculate"
  attr :coming_soon, :boolean, default: false
  attr :bottom_left, :boolean, default: false
  attr :bottom_right, :boolean, default: false

  def category(assigns) do
    ~H"""
    <div class="relative group">
      <a href={!@coming_soon and "quiz?category=#{@name}"} class={"#{@coming_soon and "cursor-not-allowed"} block select-none px-2 bg-black rounded-xs py-0.5 relative before:absolute before:h-1.25 before:w-full before:top-full before:left-1/2 before:-translate-x-1/2"}><%= @name %></a>
      <%= if !@coming_soon do %>
        <div class={[
          "opacity-0 pointer-events-none group-hover:opacity-100 group-hover:pointer-events-auto ease duration-150 transition-opacity",
          "absolute text-center -translate-x-1/2 left-1/2 mt-1",
          "font-space-grotesk [-webkit-text-stroke:0.3px_#000000] selection:[-webkit-text-stroke:0.3px_white] text-xs border-[1.5px] px-2 pt-0.5 pb-0.75 z-1 w-45 text-black",
          @bottom_left and "w-40 max-[640px]:ml-12",
          @bottom_right and "max-[640px]:-translate-x-[70%]",
          @topic == "calculate" and "bg-[#CBB5E2]",
          @topic == "conversion" and "bg-[#9AD6A1]",
          @topic == "arithmetic" and "bg-[#e7c2b9]",
        ]}><%= @hint %></div>
      <% else %>
        <div class={["opacity-0 pointer-events-none group-hover:opacity-100 group-hover:pointer-events-auto [-webkit-text-stroke:0.3px_black]",
            "ease duration-150 transition-opacity absolute text-center -translate-x-1/2 left-1/2 mt-1 select-none",
            "whitespace-nowrap bg-gray-300 text-black text-xs px-2 pb-0.5 pt-px rounded-xs z-1",
        ]}>coming soon</div>
      <% end %>
    </div>
    """
  end


  def cheatsheet_btn(assigns) do
    ~H"""
    <div class="cursor-not-allowed border-[1.5px] shadow-[2px_2px_black] pt-0.75 pl-3 pr-2.75 bg-white/50 select-none ease-hover hover:shadow-[3.2px_3.2px_#172554] hover:bg-white relative
    after:content-['coming_soon'] after:absolute after:left-full after:whitespace-nowrap after:bg-black/70 after:text-white after:text-sm after:px-2 after:pt-px after:ml-3 after:mt-0.5 after:rounded-xs after:hidden hover:after:inline">cheatsheet</div>
    """
  end


  def date_of_completion(assigns) do
    ~H"""
    <div class="underline decoration-wavy underline-offset-[2.5px] cursor-default text-blue-950 decoration-black hover:decoration-blue-950 hover:text-black ease-hover select-none">completed:<time datetime="2026-12-17 12:15" class="select-all"> 17/12/2026</time></div>
    """
  end
end
