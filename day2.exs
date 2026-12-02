defmodule Day2 do
  def read_file(input_path) do
    Enum.reduce(
      File.stream!(input_path),
      Map.new(),
      fn input_line, map ->
        key = String.to_integer(String.trim(input_line))
        Map.update(
          map,
          key,
          1, # if not found, default to 1.
          fn input -> input + 1 end)
      end
    )
  end

  def sort_map(map) do
    Enum.sort_by(map, fn {_, occurance} -> occurance end)
  end

  def answer(tuples) do
    [first, second, third | _] = tuples
    {first_value, _} = first
    {second_value, _} = second
    {third_value, _} = third
    first_value * second_value * third_value
  end
end

map = Day2.read_file("input/day2")
sorted = Day2.sort_map(map)
IO.inspect(Day2.answer(sorted))
