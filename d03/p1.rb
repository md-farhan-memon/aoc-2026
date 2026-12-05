input = File.read("input.txt")
map = []
trees = []
input.each_line.with_index do |row, i|
  arr = []
  row.strip.each_char.with_index do |char, j|
    arr << char
    trees << [i, j] if char == '#'
  end
  map << arr
end

l = map.first.length
corners = (0...l).map do |i|
  [[0, (1 + i)], [(1 + i), 0], [(1 + i), (1 + i)]]
end
count = 0

trees.each do |tree|
  corners.each do |corner|
    found = true
    corner.each do |c|
      nxt = tree.zip(c).map(&:sum)
      if !(map[nxt[0]] && map[nxt[0]][nxt[1]] == '#')
        found = false
        break
      end
    end
    count += 1 if found
  end
end

p count
