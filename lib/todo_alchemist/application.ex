defmodule TodoAlchemist.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TodoAlchemistWeb.Telemetry,
      TodoAlchemist.Repo,
      {DNSCluster, query: Application.get_env(:todo_alchemist, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: TodoAlchemist.PubSub},
      # Start a worker by calling: TodoAlchemist.Worker.start_link(arg)
      # {TodoAlchemist.Worker, arg},
      # Start to serve requests, typically the last entry
      TodoAlchemistWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: TodoAlchemist.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    TodoAlchemistWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
