defmodule StatePrinter do
  @moduledoc """
  `StatePrinter` is a module to print out the state of the Tower of Hanoi solver.
  """

  @doc """
  Prints a state in ascii to visually understand what is happening.
  """
  def print(state) do
    print_rows(state, [])
    |> Enum.reverse()
    |> Enum.join("\n")
    |> Kernel.<>("\n")
  end

  defp print_rows(state, rows) do
    width = get_max_col_width(state)

    if has_printable_row?(state) do
      {row, rest} = print_row_and_pop(state, width)
      print_rows(rest, [row | rows])
    else
      print_footer(state, width) ++ rows
    end
  end

  defp has_printable_row?(state) do
    0..(tuple_size(state) - 1)
    |> Enum.map(&elem(state, &1))
    |> Enum.any?(&(not Enum.empty?(&1)))
  end

  defp print_padded("-", width), do: String.duplicate("-", width + 2)
  defp print_padded(" ", width), do: String.duplicate(" ", width + 2)

  defp print_padded(n, width) when is_integer(n) do
    num =
      n
      |> Integer.to_string()
      |> String.pad_leading(width, " ")

    " " <> num <> " "
  end

  defp get_max_col_width(state) do
    0..(tuple_size(state) - 1)
    |> Enum.map(&elem(state, &1))
    |> Enum.map(fn
      [] -> 0
      peg when is_list(peg) -> Enum.max(peg)
    end)
    |> Enum.max()
    |> Integer.to_string()
    |> String.graphemes()
    |> Enum.count()
  end

  defp print_row_and_pop(state, width) do
    [popped, remaining] = pop_row(state)
    {print_row(popped, width), remaining}
  end

  defp pop_row(state) do
    max_height =
      0..(tuple_size(state) - 1)
      |> Enum.map(&elem(state, &1))
      |> Enum.map(&Enum.count/1)
      |> Enum.max()

    0..(tuple_size(state) - 1)
    |> Enum.map(&elem(state, &1))
    |> Enum.map(fn
      [] -> [nil, []]
      [top | rest] = list -> if length(list) == max_height, do: [top, rest], else: [nil, list]
    end)
    |> Enum.zip()
  end

  defp print_row(row, width) do
    row
    |> Tuple.to_list()
    |> Enum.reduce("|", fn
      nil, line -> line <> print_padded(" ", width) <> "|"
      n, line when is_integer(n) -> line <> print_padded(n, width) <> "|"
    end)
  end

  defp print_footer(state, width) do
    [
      print_horizontal_line(tuple_size(state) - 1, width),
      print_peg_numbers(tuple_size(state) - 1, width),
      print_horizontal_line(tuple_size(state) - 1, width)
    ]
  end

  defp print_horizontal_line(splits, width) do
    0..splits
    |> Enum.reduce("+", fn _, line -> line <> print_padded("-", width) <> "+" end)
  end

  defp print_peg_numbers(splits, width) do
    0..splits
    |> Enum.reduce("|", fn n, line -> line <> print_padded(n, width) <> "|" end)
  end
end
