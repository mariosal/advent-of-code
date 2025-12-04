# frozen_string_literal: true

def solution
  grid = File.read('input04.txt').split("\n").map(&:chars)

  # PART 1
  count, = tick(grid)
  pp count

  # PART 2
  total_count = 0

  loop do
    count, grid = tick(grid)
    break if count == 0

    total_count += count
  end

  pp total_count
end

NEIGHBOR_LIMIT = 4

def tick(grid)
  count = 0
  new_grid = Array.new(grid.size) { Array.new(grid[0].size) }

  (0...grid.size).each do |i|
    (0...grid[i].size).each do |j|
      new_grid[i][j] = grid[i][j]

      if grid[i][j] == '@' && neighbors(grid, i, j) < NEIGHBOR_LIMIT
        count += 1
        new_grid[i][j] = '.'
      end
    end
  end

  [count, new_grid]
end

DI = [-1, 0, 1, 0, -1, 1, 1, -1].freeze
DJ = [0, 1, 0, -1, -1, -1, 1, 1].freeze

def neighbors(grid, i, j)
  (0...8).count do |d|
    ni = i + DI[d]
    nj = j + DJ[d]

    next if ni < 0 || ni >= grid.size || nj < 0 || nj >= grid[i].size

    grid[ni][nj] == '@'
  end
end

solution
