input = File.read("input.txt")
map = []
trees = []
tilts = []
count = 0
l = input.lines.count

input.each_line.with_index do |row, i|
  arr = []
  row.strip.each_char.with_index do |char, j|
    arr << char
    trees << [i, j] if char == '#'
    tilts << [[i, j], [i+j, j-i], [j, -i]] if j > 0 && (i + j) < l
  end
  map << arr
end

trees.each do |tree|
  # puts "tree: #{tree}"
  tilts.each do |tilt|
    found = true
    # p = []
    tilt.each do |t|
      nxt = tree.zip(t).map(&:sum)
      # p << nxt
      if !(!nxt[0].negative? && !nxt[1].negative? && map[nxt[0]] && map[nxt[0]][nxt[1]] == '#')
        found = false
        break
      end
    end
    if found
      count += 1
      # puts "ttt #{p}"
    end
  end
end

p count
# puts "----"
# p trees
