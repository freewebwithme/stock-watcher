defmodule StockWatcherWeb.PageController do
  use StockWatcherWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
