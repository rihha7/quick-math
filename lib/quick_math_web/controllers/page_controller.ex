defmodule QuickMathWeb.PageController do
  use QuickMathWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
