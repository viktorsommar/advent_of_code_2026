require "byebug"

class DayTwo

  PATTERN = ["r", "o", "y", "g", "b", "v"]

  def travel_distance(program: File.open("dataset.txt"))
    program = program.read.strip.chars

    position = 0
    travel_distance = 0

    PATTERN.cycle.each do |p|
      if position == 0 && program[0] == "r"
        travel_distance += 6
      end

      if program[position] != p
        travel_distance += 1
        next
      else
        position += 1
      end

      if position >= program.length
        break
      else
        travel_distance += 1
        next
      end
    end

    travel_distance
  end
end
