defmodule TodoAlchemist.Repo do
  use Ecto.Repo,
    otp_app: :todo_alchemist,
    adapter: Ecto.Adapters.Postgres
end
