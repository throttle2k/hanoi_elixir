defmodule HanoiSolver do
  @moduledoc """
  `HanoiElixir` is an implementation of a solver for the Tower of Hanoi puzzle.
  https://en.wikipedia.org/wiki/Tower_of_Hanoi
  """
  def solve(n) do
    state = {1..n |> Range.to_list(), [], []}
    {_final_state, states} = do_solve(state, n, 0, 2, 1)

    [state | states]
    |> Enum.map(&StatePrinter.print/1)
    |> Enum.join("\n\n")
    |> IO.puts()
  end

  defp do_solve(state, 0, _from, _to, _aux), do: {state, []}

  defp do_solve(state, n, from, to, aux) do
    {state_after_step1, states1} = do_solve(state, n - 1, from, aux, to)
    {:ok, state_after_move} = move(state_after_step1, from, to)
    {final_state, states3} = do_solve(state_after_move, n - 1, aux, to, from)
    {final_state, states1 ++ [state_after_move] ++ states3}
  end

  defp move(state, from, to) do
    with {:ok, disk, state_after_pop} <- pop_from(state, from),
         {:ok, state_after_push} <- push_to(state_after_pop, disk, to) do
      {:ok, state_after_push}
    end
  end

  defp pop_from(state, peg) do
    case elem(state, peg) do
      [] -> {:error, :empty_peg}
      [n | rest] -> {:ok, n, put_elem(state, peg, rest)}
    end
  end

  defp push_to(state, disk, peg) do
    case elem(state, peg) do
      [] ->
        {:ok, put_elem(state, peg, [disk])}

      [prev_disk | _rest] = curr when prev_disk > disk ->
        {:ok, put_elem(state, peg, [disk | curr])}

      _ ->
        {:error, :invalid_move}
    end
  end
end
