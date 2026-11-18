defmodule QuickMath.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      QuickMathWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:quick_math, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: QuickMath.PubSub},
      # Start a worker by calling: QuickMath.Worker.start_link(arg)
      # {QuickMath.Worker, arg},
      # Start to serve requests, typically the last entry
      QuickMathWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: QuickMath.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    QuickMathWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
