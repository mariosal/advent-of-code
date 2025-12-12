def solution
  points = File.read('input09.txt').split("\n").map { |line| line.split(',').map(&:to_i).reverse }

  max = 0
  (0...(points.size - 1)).each do |i|
    y1, x1 = points[i]
    ((i + 1)...points.size).each do |j|
      y2, x2 = points[j]

      max = [max, (y1 - y2 + 1).abs * (x1 - x2 + 1).abs].max
    end
  end
  pp max

  grid = Hash.new { |h, k| h[k] = Hash.new { |h2, k2| h2[k2] = '.' } }
  horizontal = Hash.new { |h, k| h[k] = [] }
  points.each do |y, x|
    horizontal[y] << x
    grid[y][x] = '#'
  end

  (0...(points.size)).each do |i|
    y1, x1 = points[i]
    y2, x2 = points[(i + 1) % points.size]

    mark(grid, horizontal, y1, x1, y2, x2)
  end

  work(grid, horizontal)
end

def work(grid, horizontal)
  start = [50_143, 94_800]
  # start= [48628, 94800]
  right_hit = false
  max = 0
  (1..).each do |size|
    y = start[0] + size
    break if right_hit && grid[y][start[1]] == '.'

    right_hit = true if grid[y][start[1]] != '.'

    x = horizontal[y].select { |x| x < start[1] }.max

    next unless grid[y][x] == '#'

    width = start[1] - x + 1
    height = size + 1
    area = width * height
    max = [max, area].max
  end
  pp max
end

def dir(y1, x1, y2, x2)
  return 'R' if y1 == y2 && x1 < x2
  return 'L' if y1 == y2 && x1 > x2
  return 'D' if x1 == x2 && y1 < y2

  'U' if x1 == x2 && y1 > y2
end

DIR = {
  'R' => [0, 1],
  'L' => [0, -1],
  'D' => [1, 0],
  'U' => [-1, 0]
}.freeze

def mark(grid, horizontal, y1, x1, y2, x2)
  d = dir(y1, x1, y2, x2)
  dy, dx = DIR[d]

  cy = y1
  cx = x1
  while cy != y2 || cx != x2
    if grid[cy][cx] != '#'
      horizontal[cy] << cx
      grid[cy][cx] = 'X'
    end
    cy += dy
    cx += dx
  end
end

solution
