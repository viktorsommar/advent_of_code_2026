require "rspec/autorun"
require_relative "day_two.rb"

describe "DayTwo" do
  it "calculates travel based on program obbvb" do
    c = DayTwo.new
    File.write("dataset_example.txt", "obbvb")

    result = c.travel_distance(program: File.open("dataset_example.txt"))

    expect(result).to eq(16)
  end

  it "calculates travel based on program roygbv" do
    c = DayTwo.new
    File.write("dataset_example.txt", "roygbv")

    result = c.travel_distance(program: File.open("dataset_example.txt"))

    expect(result).to eq(11)
  end

  it "calculates travel based on program vbgyor" do
    c = DayTwo.new
    File.write("dataset_example.txt", "vbgyor")

    result = c.travel_distance(program: File.open("dataset_example.txt"))

    expect(result).to eq(30)
  end

  it "calculates travel based on program vvvvvv" do
    c = DayTwo.new
    File.write("dataset_example.txt", "vvvvvv")

    result = c.travel_distance(program: File.open("dataset_example.txt"))

    expect(result).to eq(35)
  end
end
