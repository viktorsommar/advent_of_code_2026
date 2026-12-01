class FirstDay

  def three_most_recurring(file: File.open("dataset.txt"))
    dataset = file.read.split("\n")
    hash = Hash.new

    dataset.each do |n|
      if hash[n]
        hash[n] += 1
      else
        hash[n] = 1
      end
    end

    hash.sort_by { |k, v| -v}.take(3).map { _1.first.to_i }
  end

  def multiply(numbers)
    numbers.inject(:*)
  end
end
