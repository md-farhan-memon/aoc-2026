input = File.read("input.txt")
count = 0

bc = input.each_line.map(&:strip).join.gsub('?', '.')
l = bc.scan(/[a-z]/).uniq.count
t = bc.size

puts "bc: #{bc}"
puts "l: #{l}"
puts "t: #{t}"

l.upto(t-1).each do |i|
  puts "i: #{i}"
  splits = bc.split('').each_slice(i).to_a
  # puts splits.to_s
  base = splits[0]
  next if base.uniq == ['.']

  matching = true
  splits[1..-1].each do |split|
    if split.count < base.count
      # puts "PADDED ===================="
      split = split.fill('.', split.length...base.count)
    end
    # puts "#{base} =~ #{split}"
    base.each_with_index do |char, index|
      unless char == '.' || split[index] == '.' || split[index] == char
        matching = false
        break
      end
    end
    break unless matching
  end
  if matching
    count = base.count
    break
  end
end

puts count

# 1589
# 