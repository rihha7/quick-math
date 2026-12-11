defmodule QuickMathWeb.IconComponents do
  use Phoenix.Component

  def speech_bubble_tail(assigns) do
    ~H"""
    <span class="absolute top-full -mt-2 left-1/6">
      <svg width="51" height="33" viewBox="0 0 51 33" fill="none" xmlns="http://www.w3.org/2000/svg"><path d="M3.98692 27.8857C11.3297 19.7985 11.791 15.3881 11.5 5H49C38.502 23.9274 30.6802 28.3522 5.69545 31.364C3.81611 31.5905 2.71446 29.2872 3.98692 27.8857Z" fill="#B5D0EE" stroke-width="1.5" stroke="black"/><rect x="10" width="41" height="8" fill="#B5D0EE"/></svg>
    </span>
    """
  end


  def checkmark_icon(assigns) do
    ~H"""
    <div class="flex bg-white/40 border-[1.5px] p-0.5 rounded-sm">
      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.1" stroke="currentColor" class="size-5"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12.75 11.25 15 15 9.75M21 12c0 1.268-.63 2.39-1.593 3.068a3.745 3.745 0 0 1-1.043 3.296 3.745 3.745 0 0 1-3.296 1.043A3.745 3.745 0 0 1 12 21c-1.268 0-2.39-.63-3.068-1.593a3.746 3.746 0 0 1-3.296-1.043 3.745 3.745 0 0 1-1.043-3.296A3.745 3.745 0 0 1 3 12c0-1.268.63-2.39 1.593-3.068a3.745 3.745 0 0 1 1.043-3.296 3.746 3.746 0 0 1 3.296-1.043A3.746 3.746 0 0 1 12 3c1.268 0 2.39.63 3.068 1.593a3.746 3.746 0 0 1 3.296 1.043 3.746 3.746 0 0 1 1.043 3.296A3.745 3.745 0 0 1 21 12Z" /></svg>
    </div>
    """
  end


  def clock_icon1(assigns) do
    ~H"""
    <div class="flex bg-white/40 border-[1.5px] p-0.75 pt-[2.5px] pr-[2.5px] rounded-sm">
      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.1" stroke="currentColor" class="size-4.5"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6v6h4.5m4.5 0a9 9 0 1 1-18 0 9 9 0 0 1 18 0Z" /></svg>
    </div>
    """
  end
  

  def warning_icon(assigns) do
    ~H"""
    <div class="flex bg-white/40 border-[1.5px] p-1 rounded-sm">
      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="2.5" stroke="currentColor" class="size-4">
        <path stroke-linecap="round" stroke-linejoin="round" d="M12 9v3.75m-9.303 3.376c-.866 1.5.217 3.374 1.948 3.374h14.71c1.73 0 2.813-1.874 1.948-3.374L13.949 3.378c-.866-1.5-3.032-1.5-3.898 0L2.697 16.126ZM12 15.75h.007v.008H12v-.008Z" />
      </svg>
    </div>
    """
  end


  def loading_bar(assigns) do
    ~H"""
    <div class="border-2 rounded-full p-0.5 mx-auto mt-13 w-70"> 
      <div class="bg-black rounded-full h-2 w-1/2 animate-loading"></div>
    </div>
    <div id="loading-percentage" class="text-center mt-2 text-[1.05rem] ml-0.5 select-none">0%</div>
    """
  end


  def home_icon(assigns) do
    ~H"""
    <a href="/" class="bg-blue-200 border-2 border-black rounded-[3px] pb-px size-7.75 flex items-center justify-center cursor-pointer hover:bg-black hover:text-blue-200 ease-hover">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" class="size-5.25"><path d="M11.47 3.841a.75.75 0 0 1 1.06 0l8.69 8.69a.75.75 0 1 0 1.06-1.061l-8.689-8.69a2.25 2.25 0 0 0-3.182 0l-8.69 8.69a.75.75 0 1 0 1.061 1.06l8.69-8.689Z" /><path d="m12 5.432 8.159 8.159c.03.03.06.058.091.086v6.198c0 1.035-.84 1.875-1.875 1.875H15a.75.75 0 0 1-.75-.75v-4.5a.75.75 0 0 0-.75-.75h-3a.75.75 0 0 0-.75.75V21a.75.75 0 0 1-.75.75H5.625a1.875 1.875 0 0 1-1.875-1.875v-6.198a2.29 2.29 0 0 0 .091-.086L12 5.432Z" /></svg>
    </a>
    """
  end


  def arrow_right_icon(assigns) do
    ~H"""
    <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke-width="3" stroke="currentColor" class="size-0 pointer-events-none -mt-0.75 mr-1.75 group-hover:size-4 transition-[width] duration-175"><path stroke-linecap="round" stroke-linejoin="round" d="M13.5 4.5 21 12m0 0-7.5 7.5M21 12H3" /></svg>
    """
  end
end
