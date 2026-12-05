input = File.read("input.txt")
count = 0

input.each_line.map(&:strip).each.with_index(1) do |bc, index|
  bc = bc.gsub('?', '.')
  l = bc.scan(/[a-z]/).uniq.count
  t = bc.size

  if l.zero? || l == 1
    count += 1
    # puts "#{index} --- #{bc} ==> r ==> 1"
    # puts 1
  else
    l.upto(t).each do |i|
      # puts "i: #{i}"
      splits = bc.split('').each_slice(i).to_a
      base = splits[0]
      # next if base.uniq == ['.']
  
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
        count += base.count
        break
        # puts base.count
        # puts "#{index} --- #{bc} ==> #{base} ==> #{base.count}"
      # else
      #   count += t
      #   puts "#{index} --- #{bc} ==> #{base} ==> #{base.count}"
      end
    end
  end
end

puts count
