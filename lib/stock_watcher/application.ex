defmodule StockWatcher.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      StockWatcher.External.AlpacaWebsocketClient,
      StockWatcherWeb.Telemetry,
      StockWatcher.Repo,
      {DNSCluster, query: Application.get_env(:stock_watcher, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: StockWatcher.PubSub},
      # Start a worker by calling: StockWatcher.Worker.start_link(arg)
      # {StockWatcher.Worker, arg},
      # Start to serve requests, typically the last entry
      StockWatcherWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: StockWatcher.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    StockWatcherWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
