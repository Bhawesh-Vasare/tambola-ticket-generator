def generate_ticket
  rows = 3
  cols = 9
  total_numbers = 15
  column_ranges = [
    (1..9), (10..19), (20..29), (30..39),
    (40..49), (50..59), (60..69), (70..79), (80..90)
  ]

  tambola_ticket = Array.new(rows) { Array.new(cols, nil) }
  r = Random.new

  nums_per_col = Array.new(cols, 1) 
  remaining_num = total_numbers - cols

  while remaining_num > 0
    c = r.rand(0...cols)
    if nums_per_col[c] < 3
      nums_per_col[c] += 1
      remaining_num -= 1
    end
  end

  cols.times do |col|
    count = nums_per_col[col]
    rows_to_fill = (0...rows).to_a.sample(count).sort
    numbers = column_ranges[col].to_a.sample(count).sort

    count.times do |i|
      tambola_ticket[rows_to_fill[i]][col] = numbers[i]
    end
  end
  
  tambola_ticket.each do |row|
    puts row.map { |n| n.nil? ? "  " : n.to_s.rjust(2, ' ') }.join(" | ")
  end
end

generate_ticket
