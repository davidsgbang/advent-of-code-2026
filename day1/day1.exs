defmodule Day1.Module do
  def stream_file(file) do
    file
    |> File.stream!()
    |> Enum.reduce(Map.new(), fn line, map ->
      key = String.trim(line)
      Map.update(map, key, 1, fn entry ->
        entry + 1
      end)
    end)
  end

  def sort_map(map) do
    Enum.sort_by(map, fn {_, v} -> v end, :desc)
  end

  def answer(tuples) do
    tuples
    |> Enum.take(3)
    |> Enum.map(
        fn {k, _} ->
          {int, _} = Integer.parse(k)
          int
        end)
    |> Enum.product()
  end
end

map = Day1.Module.stream_file("input/day1")
sorted_map = Day1.Module.sort_map(map)
IO.puts(Day1.Module.answer(sorted_map))
