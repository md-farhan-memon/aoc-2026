input = File.read("input.txt")
counts = Hash.new(0)
input.each_line do |line|
    id = line.strip.to_i
    counts[id] += 1
end

puts counts.sort_by { |k, v| v }.first(3).to_h.keys.reduce(:*)
