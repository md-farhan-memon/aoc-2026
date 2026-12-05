input = File.read("input.txt")
# input = 'roygbvroygbvroygbv'
distances = {
    'r' => 1,
    'o' => 2,
    'y' => 3,
    'g' => 4,
    'b' => 5,
    'v' => 6
}
waypoints = Hash.new(0)
order = 'rvbgyo'.chars
input.each_char do |char|
  waypoints[char] += 1
end
rearranged_input = order.map { |char| char*waypoints[char] }.join('')
distance = 0
current = rearranged_input[0]
rearranged_input.each_char do |char|
    # puts "distance: #{distance} | from: #{current}|#{distances[current]} | to: #{char}|distances[char] | next: #{distances[char] - distances[current]}"
    d = distances[char] - distances[current]
    if d.positive?
      distance += d
    else
      distance += (6 + d)
    end
    current = char
    # puts "===> #{distance}"
end

puts distance
