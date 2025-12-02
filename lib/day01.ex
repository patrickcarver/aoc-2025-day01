defmodule Day01 do
  def part1(file_name) do
    file_name
    |> translate_from_file()
    |> Enum.reduce({50, 0}, fn rotation, {position, zero_count} ->
      raw = rem(position + rotation, 100)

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
    |> Enum.reduce({50, 0}, fn rotation, {position, zero_count} ->
      direction = if rotation > 0, do: 1, else: -1
      steps = abs(rotation)

      step(steps, zero_count, position, direction)
    end)
    |> elem(1)
  end

  defp step(0, zero_count, position, _direction) do
    {position, zero_count}
  end

  defp step(steps, current_zero_count, current_position, direction) do
    new_position = current_position + direction

    new_position =
      cond do
        new_position == 100 -> 0
        new_position == -1 -> 99
        true -> new_position
      end

    new_zero_count =
      if new_position == 0 do
        current_zero_count + 1
      else
        current_zero_count
      end

    step(steps - 1, new_zero_count, new_position, direction)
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
