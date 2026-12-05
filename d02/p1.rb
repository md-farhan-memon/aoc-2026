input = File.read("input.txt")
# input = 'rrbbyy'
distances = {
    'r' => 1,
    'o' => 2,
    'y' => 3,
    'g' => 4,
    'b' => 5,
    'v' => 6
}
distance = 0
current = 'r'
input.each_char do |char|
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
