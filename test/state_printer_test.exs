defmodule StatePrinterTest do
  use ExUnit.Case

  test "can print an empty 3 peg state" do
    state = {[], [], []}

    assert StatePrinter.print(state) == """
           +---+---+---+
           | 0 | 1 | 2 |
           +---+---+---+
           """
  end

  test "can print a 3 peg state" do
    state = {[1, 2, 3], [], []}

    assert StatePrinter.print(state) == """
           | 1 |   |   |
           | 2 |   |   |
           | 3 |   |   |
           +---+---+---+
           | 0 | 1 | 2 |
           +---+---+---+
           """
  end

  test "can print a 4 peg state" do
    state = {[1, 2, 3, 4], [], [], []}

    assert StatePrinter.print(state) == """
           | 1 |   |   |   |
           | 2 |   |   |   |
           | 3 |   |   |   |
           | 4 |   |   |   |
           +---+---+---+---+
           | 0 | 1 | 2 | 3 |
           +---+---+---+---+
           """
  end

  test "can print a 4 peg state with different heigths" do
    state = {[3], [1, 4], [2], []}

    assert StatePrinter.print(state) == """
           |   | 1 |   |   |
           | 3 | 4 | 2 |   |
           +---+---+---+---+
           | 0 | 1 | 2 | 3 |
           +---+---+---+---+
           """
  end
end
