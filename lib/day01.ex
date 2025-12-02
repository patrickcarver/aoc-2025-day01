defmodule Day01 do
  def part1(file_name) do
    file_name
    |> translate_from_file()
    |> Enum.reduce({50, 0}, fn rotation, {pos, zero_count} ->
      raw = rem(pos + rotation, 100)

      cond do
        raw == 0 ->
          {0, zero_count + 1}

        raw > 0 ->
          {raw, zero_count}

        raw < 0 ->
          {raw + 100, zero_count}
      end
    end)
    |> elem(1)
  end

  def part2(file_name) do
    file_name
    |> translate_from_file()
    |> Enum.reduce({50, 0}, fn delta, {pos, count} ->
      direction = if delta > 0, do: 1, else: -1
      steps = abs(delta)

      1..steps
      |> Enum.reduce({pos, count}, fn _step, {current_pos, current_count} ->
        next_pos = current_pos + direction

        next_pos =
          cond do
            next_pos == 100 -> 0
            next_pos == -1 -> 99
            true -> next_pos
          end

        new_count =
          if next_pos == 0 do
            current_count + 1
          else
            current_count
          end

        {next_pos, new_count}
      end)
    end)
    |> elem(1)
  end

  defp translate_from_file(file_name) do
    file_name
    |> File.stream!()
    |> Stream.map(&String.trim_trailing/1)
    |> Stream.map(&translate/1)
  end

  defp translate("L" <> num) do
    int = String.to_integer(num)
    -int
  end

  defp translate("R" <> num) do
    String.to_integer(num)
  end
end
