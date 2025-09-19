class Processor
  # a comment
  def self.sorted_names(data)

    data
      .sort_by { |obj| obj[:created_at] }
      .reverse
      .map { |obj| obj[:name] }
      .compact
      .uniq
  end
end
