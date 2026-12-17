defmodule QuickMathWeb.PageControllerTest do
  use QuickMathWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "<title>QuickMath</title>"
  end
end
