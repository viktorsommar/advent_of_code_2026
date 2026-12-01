require "rspec/autorun"
require_relative "first_day.rb"

describe "FirstDay" do
  it "find the three most recurring numbers" do
    c = FirstDay.new
    result = c.three_most_recurring(file: File.open("dataset_example.txt"))

    expect(result).to match_array([76, 57, 43])
  end

  it "multiplies the given array of numbers" do
    result = FirstDay.new.multiply([76, 57, 43])
    expect(result).to eq(186276)
  end

  it "find the three least common numbers" do
    c = FirstDay.new
    result = c.three_least_recurring(file: File.open("dataset_example.txt"))

    expect(result).to match_array([45, 78, 55])
  end
end
