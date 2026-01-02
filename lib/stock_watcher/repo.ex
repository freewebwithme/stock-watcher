defmodule StockWatcher.Repo do
  use Ecto.Repo,
    otp_app: :stock_watcher,
    adapter: Ecto.Adapters.Postgres
end
