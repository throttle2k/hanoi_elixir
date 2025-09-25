defmodule HanoiElixirTest do
  use ExUnit.Case
  doctest HanoiElixir

  test "greets the world" do
    assert HanoiElixir.hello() == :world
  end
end
