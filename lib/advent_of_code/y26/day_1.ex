defmodule AdventOfCode.Y26.Day1 do
  @moduledoc """
  https://adventofcode.com/2026/day/1
  """
  alias AdventOfCode.Helpers

  @year "y26"
  @day 1

  @doc """
  Examples:

      iex> Day1.part_1()
      16_309_368

  """
  @spec part_1() :: integer
  def part_1() do
    get_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_key, val} -> val end, :desc)
    |> multiply_top_three()
  end

  @doc """
  Examples:

      iex> Day1.part_2()
      60_294_190

  """
  @spec part_2() :: integer
  def part_2() do
    get_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_key, val} -> val end, :asc)
    |> multiply_top_three()
  end

  ################################################################################ 
  # PRIVATE
  ################################################################################ 

  @spec get_input() :: list(integer)
  defp get_input(), do: Helpers.get_input_as_list_of_integers(@year, @day)

  @spec multiply_top_three(list(tuple)) :: integer
  def multiply_top_three(frequencies) do
    frequencies
    |> Enum.take(3)
    |> Enum.reduce(1, fn {key, _val}, acc -> acc * key end)
  end
end
