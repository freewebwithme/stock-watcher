defmodule StockWatcher.External.AlpacaWebsocketClient do
  use WebSockex

  require Logger

  def start_link(state) do
    configs = configs()
    WebSockex.start_link(configs[:market_data_url], __MODULE__, state)
  end

  def handle_frame({type, msg}, state) do
    IO.puts("Received Message - Type: #{inspect(type)} -- Message: #{inspect(msg)}")
    configs = configs()

    auth_msg = %{
      action: "auth",
      key: configs[:api_key],
      secret: configs[:secret]
    }

    case Jason.decode!(msg) do
      [%{"T" => "success", "msg" => "connected"}] ->
        {:reply, {:text, Jason.encode!(auth_msg)}, state}

      _ ->
        {:ok, state}
    end
  end

  def handle_cast({:send, {type, msg} = frame}, state) do
    IO.puts("Sending #{type} frame with payload: #{msg}")
    {:reply, frame, state}
  end

  defp configs,
    do: Application.get_env(:stock_watcher, StockWatcher.External.AlpacaWebsocketClient)
end
