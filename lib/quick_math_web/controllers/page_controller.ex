defmodule QuickMathWeb.PageController do
  use QuickMathWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end

  def quiz(conn, _params) do
    render(conn, :quiz)
  end
end
