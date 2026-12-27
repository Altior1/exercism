defmodule TakeANumber do
  @moduledoc """
  Un module qui gère un ticket, à la manière d'une file d'attente. L'interêt est la délégation dans     un processus séparé
  """

  @doc  """
  fonction qui lance un process

  ## Exemples
  
    iex> TakeANumber.start()
    pid
  """
  def start() do
    spawn(fn -> loop(0)
    end)
  end

  defp loop(state) do
    receive do
      {:report_state, sender_pid} -> 
        send(sender_pid, state) 
        loop(state)
      {:take_a_number, pid} -> 
        send(pid, state+1)
        loop(state+1)
      :stop -> :nil
      _ -> loop(state)
    end
  end
end
