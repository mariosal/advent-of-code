# frozen_string_literal: true

def solution
  ranges, availables = File.read('input05.txt').split("\n\n")

  ranges = ranges.split("\n").map do |line|
    a, b = line.split('-').map(&:to_i)

    (a..b)
  end.sort_by(&:begin)

  # Part 1
  pp(availables.split("\n").map(&:to_i).count { |a| ranges.any? { |r| r.cover?(a) } })

  # Part 2
  i = 0
  while i < ranges.size - 1
    if collision?(ranges[i], ranges[i + 1])
      ranges[i] = merge(ranges[i], ranges[i + 1])
      ranges.delete_at(i + 1)
    else
      i += 1
    end
  end

  pp(ranges.sum { |r| r.end - r.begin + 1 })
end

def collision?(range_a, range_b)
  range_a.cover?(range_b.begin) || range_a.cover?(range_b.end) ||
    range_b.cover?(range_a.begin) || range_b.cover?(range_a.end)
end

def merge(range_a, range_b)
  new_begin = [range_a.begin, range_b.begin].min
  new_end = [range_a.end, range_b.end].max

  (new_begin..new_end)
end

solution
