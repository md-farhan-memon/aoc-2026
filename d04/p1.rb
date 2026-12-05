input = File.read("input.txt")
count = 0
permutations = {
  'for_1' => 'roygbv'.chars.repeated_permutation(1),
  'for_2' => 'roygbv'.chars.repeated_permutation(2),
  'for_3' => 'roygbv'.chars.repeated_permutation(3),
  'for_4' => 'roygbv'.chars.repeated_permutation(4),
  'for_5' => 'roygbv'.chars.repeated_permutation(5),
  'for_6' => 'roygbv'.chars.repeated_permutation(6),
  'for_7' => 'roygbv'.chars.repeated_permutation(7),
  'for_8' => 'roygbv'.chars.repeated_permutation(8)
}

input.each_line.with_index(1) do |row, index|
  row = row.strip
  l = row.scan(/[a-z]/).uniq.count
  t = row.size
  done = false
  pattern = /#{row.gsub('?', '.')}/

  if l.zero?
    count += 1
    done = true
    puts "#{index} --- #{row} ==> r ==> 1"
  else
    l.upto(t-1).each do |i|
      unless (v = permutations["for_#{i}"].map(&:join).find { |p| pattern.match?(''.ljust(t, p)) }).nil?
        count += v.size
        puts "#{index} --- #{row} ==> #{v} ==> #{v.size}"
        done = true
        break
      end
    end
  end
  unless done
    count += row.size
    puts "#{index} --- as is ==> #{row} ==> #{row} ==> #{row.size}"
  end
end

puts "count: #{count}"

# 7505 - too low
# 7897 - correct
# 7919 - too high
# 
#
#
#
# def test(row)
#   row = row.strip
#   l = row.scan(/[a-z]/).uniq.count
#   t = row.size
#   done = false
#   pattern = /#{row.gsub('?', '.')}/

#   'roygbv'.chars.repeated_permutation(t).map(&:join).find { |p| pattern.match?(''.ljust(t, p)) }
# end
