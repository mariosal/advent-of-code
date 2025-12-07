# frozen_string_literal: true

def find(grid, char)
  (0...grid.size).each do |y|
    (0...grid[y].size).each do |x|
      return [y, x] if grid[y][x] == char
    end
  end
end

def tick(grid, state, count_splits, count_paths)
  new_state = Set.new

  state.each do |pos|
    y, x = pos

    next if y == grid.size - 1

    if grid[y + 1][x] == '^'
      new_state << [y + 1, x - 1]
      new_state << [y + 1, x + 1]

      count_splits += 1
      count_paths[y + 1][x - 1] += count_paths[y][x]
      count_paths[y + 1][x + 1] += count_paths[y][x]
    else
      new_state << [y + 1, x]

      count_paths[y + 1][x] += count_paths[y][x]
    end
  end

  [new_state, count_splits, count_paths]
end

def solution
  grid = File.read('input07.txt').split("\n")

  start = find(grid, 'S')
  grid[start[0]][start[1]] = '.'

  count_splits = 0

  state = Set.new
  state << start

  count_paths = Hash.new { |h, k| h[k] = Hash.new(0) }
  count_paths[start[0]][start[1]] = 1

  loop do
    state, count_splits, count_paths = tick(grid, state, count_splits, count_paths)

    break if state.empty?
  end

  pp count_splits
  pp count_paths[grid.size - 1].values.sum
end

solution
