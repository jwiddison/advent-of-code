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
    instructions = get_instructions()
    sum_distance_from_instructions(instructions)
  end

  @doc """
  Examples:

      iex> Day2.part_2()
      5_629

  """
  @spec part_2() :: integer
  def part_2() do
    sort_order = %{
      "r" => 1,
      "o" => 6,
      "y" => 5,
      "g" => 4,
      "b" => 3,
      "v" => 2
    }

    get_instructions()
    |> Enum.sort_by(fn item -> Map.get(sort_order, item) end)
    |> sum_distance_from_instructions()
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

  @spec sum_distance_from_instructions(instructions :: list(String.t())) :: sum :: integer
  defp sum_distance_from_instructions(instructions) do
    instructions
    |> Enum.reduce({"r", 0}, fn next, {previous, total} ->
      next_val = Map.get(@mapping, next)
      previous_val = Map.get(@mapping, previous)

      # I feel like there has to be a way to do this without the if using absolute value
      # but I haven't been able to think of how.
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
end
