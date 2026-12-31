defmodule AdventOfCode.Y26.Day2 do
  @moduledoc """
  https://adventofcode.com/2026/day/2
  """
  alias AdventOfCode.Helpers

  @year "y26"
  @day 2
  @mapping %{
    "r" => 1,
    "o" => 2,
    "y" => 3,
    "g" => 4,
    "b" => 5,
    "v" => 6
  }

  @doc """
  Examples:

      iex> Day2.part_1()
      3_368

  """
  @spec part_1() :: integer
  def part_1() do
    get_instructions()
    |> Enum.reduce({"r", 0}, fn next, {previous, total} ->
      next_val = Map.get(@mapping, next)
      previous_val = Map.get(@mapping, previous)

      new_total =
        if previous_val >= next_val do
          # Handle the pattern repeating
          total + next_val - (previous_val - 6)
        else
          total + next_val - previous_val
        end

      {next, new_total}
    end)
    |> elem(1)
  end

  @doc """
  Examples:

      iex> Day2.part_2()
      0

  """
  @spec part_2() :: integer
  def part_2() do
    get_instructions()
    0
  end

  ################################################################################
  # PRIVATE
  ################################################################################

  @spec get_instructions() :: String.t()
  defp get_instructions() do
    @year
    |> Helpers.get_input_as_list_of_strings(@day)
    |> hd()
    |> String.split("", trim: true)
  end
end
