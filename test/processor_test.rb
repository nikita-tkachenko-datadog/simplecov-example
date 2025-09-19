require_relative 'test_helper'
require_relative '../lib/processor'

class ProcessorTest < Minitest::Test
  def test_sorted_names
    input = [
      { name: 'Alice', created_at: Time.new(2023, 1, 1) },
      { name: 'Bob',   created_at: Time.new(2024, 1, 1) },
      { name: nil,     created_at: Time.new(2025, 1, 1) },
      { name: 'Alice', created_at: Time.new(2022, 1, 1) }
    ]

    result = Processor.sorted_names(input)
    assert_equal ['Bob', 'Alice'], result
  end
end
