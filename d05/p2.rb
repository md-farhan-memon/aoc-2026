input = File.read("input.txt")
buttons = input.split(' ')
@ops = {}

@rgx_append = /\[(.)\]/
@rgx_multiply = /\[\*(.)\]/
@rgx_divide = /\[\/(.)\]/
@rgx_replace = /\[(.)->(.)\]/
@rgx_oct = /\[oct\]/
@rgx_bksp = /\[bksp\]/

def get_op(button)
  case button
  when @rgx_append
    captures = @rgx_append.match(button).captures
    [:append, captures[0]]
  when @rgx_multiply
    captures = @rgx_multiply.match(button).captures
    [:multiply, captures[0]]
  when @rgx_divide
    captures = @rgx_divide.match(button).captures
    [:divide, captures[0]]
  when @rgx_replace
    captures = @rgx_replace.match(button).captures
    [:replace, captures[0], captures[1]]
  when @rgx_oct
    [:oct]
  when @rgx_bksp
    [:bksp]
  end
end

def get_first_ops(buttons)
  first_op_buttons = []
  buttons.each do |button|
    op = get_op(button)
    if op[0] == :append
      first_op_buttons << button
    elsif op[0] == :replace && op[1].to_i.zero? && op[2].to_i.nonzero?
      first_op_buttons << button
    end
  end

  first_op_buttons
end

def perform_op(n, op)
  case op[0]
  when :append
    "#{n}#{op[1]}".to_i
  when :multiply
    n * op[1].to_i
  when :divide
    n / op[1].to_i
  when :replace
    n.to_s.gsub(op[1], op[2]).to_i
  when :oct
    n.to_s(8).to_i
  when :bksp
    n.to_s[0...-1].to_i
  end
end

buttons.each do |b|
  @ops[b] = get_op(b)
end

def calculate(button, number)
  op = @ops[button]
  n = perform_op(number, op)
  number = n unless n > 9999

  number
end

first_buttons = get_first_ops(buttons)
numbers = Set.new
current = Set.new(first_buttons.map { |b| calculate(b, 0) })
proceed = true

while proceed
  nxt = Set.new
  new_numbers = []
  current.each do |v|
    buttons.each do |b|
      n = calculate(b, v.to_i)
      new_numbers << numbers.add?(n)
      nxt << n
    end
  end
  current = nxt
  proceed = new_numbers.any?
end

puts numbers.sum
