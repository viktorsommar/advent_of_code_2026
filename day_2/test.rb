require "rspec/autorun"
require_relative "second_day.rb"

describe "SecondDay" do
  it "calculates travel based on pattern" do
    c = SecondDay.new
    pattern1 = "roygbv"
    pattern2 = "vbgyor"
    pattern3 = "vvvvvv"

    result1 = c.travel_distance(File.open("dataset_example.txt"), pattern1)
    result2 = c.travel_distance(File.open("dataset_example.txt"), pattern2)
    result3 = c.travel_distance(File.open("dataset_example.txt"), pattern3)

    expect(result1).to eq(11)
    expect(result2).to eq(30)
    expect(result3).to eq(35)
  end
end
