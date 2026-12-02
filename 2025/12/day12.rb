def solution
  parts = File.read('input12.txt').split("\n\n").map { |part| part.split("\n") }

  shapes = parts[0..-2].map do |shape|
    shape[1..].map { |line| line.chars }
  end

  transformations = shapes.map do |shape| all_transformations(shape) end

  f = parts[-1].count { |line|
    parts = line.split(' ')

    cols, rows = parts[0][0..-2].split('x').map(&:to_i)

    freqs = parts[1..].map(&:to_i)
    grid = Array.new(rows) { Array.new(cols, '.') }
    pp [total_area(shapes, freqs), rows * cols]
    total_area(shapes, freqs) <= rows * cols
    # next
    # dfs(transformations, rows, cols, freqs, grid)
  }
  pp f
end
def total_area(shapes, freqs)
  area = 0
  shapes.each_with_index do |shape, index|
    shape_area = shape.sum { |row| row.count { |c| c != '.' } }
    area += shape_area * freqs[index]
  end
  area
end

def dfs(transformations, rows, cols, freqs, grid, index = 0, count = 0, memo = Hash.new { |h, k| h[k] = Hash.new { |h2, k2| h2[k2] = {} } })
  return memo[grid][index][count] if memo.key?(grid) && memo[grid].key?(index) && memo[grid][index].key?(count)
  if index == freqs.length
    pp grid
    return memo[grid][index][count] = true
  end

  return memo[grid][index][count] = dfs(transformations, rows, cols, freqs, grid, index + 1, 0) if count == freqs[index]

  (0...grid.size).each do |r|
    (0...grid[0].size).each do |c|
      transformations[index].each do |shape|
        if can_place?(grid, shape, r, c)
          # ngrid = grid.map(&:dup)
          ngrid = grid
          place_shape!(ngrid, shape, r, c, '#')
          if dfs(transformations, rows, cols, freqs, ngrid, index, count + 1, memo)
            return memo[ngrid][index][count] = true
          end
          place_shape!(grid, shape, r, c, '.')
        end
      end
    end
  end

  memo[grid][index][count] = false
end

def can_place?(grid, shape, r, c)
  (0...shape.size).each do |i|
    (0...shape[0].size).each do |j|
      next if shape[i][j] == '.'

      return false if r + i >= grid.size || c + j >= grid[0].size
      return false if grid[r + i][c + j] != '.'
    end
  end

  true
end

def place_shape!(grid, shape, r, c, char)
  (0...shape.size).each do |i|
    (0...shape[0].size).each do |j|
      next if shape[i][j] == '.'

      grid[r + i][c + j] = char
    end
  end
end

def all_transformations(shape)
  transformations = []
  current_shape = shape
  4.times do
    transformations << current_shape
    transformations << flip_horizontally(current_shape)
    transformations << flip_vertically(current_shape)
    current_shape = rotate(current_shape)
  end
  transformations.uniq
end

def rotate(shape)
  shape.transpose.map(&:reverse)
end

def flip_horizontally(shape)
  shape.map(&:reverse)
end

def flip_vertically(shape)
  shape.reverse
end

solution
