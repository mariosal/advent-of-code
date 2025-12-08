class UnionFind
  def initialize(n)
    @parents = Array.new(n) { |i| i }
    @ranks = Array.new(n, 0)
    @sizes = Array.new(n, 1)
  end

  def find(i)
    @parents[i] = find(@parents[i]) if @parents[i] != i
    @parents[i]
  end

  def union(a, b)
    a = find(a)
    b = find(b)
    return false if a == b

    a, b = b, a if @ranks[a] < @ranks[b]

    @parents[b] = a
    @sizes[a] += @sizes[b]
    @ranks[a] += 1 if @ranks[a] == @ranks[b]

    true
  end

  def root_sizes
    @sizes.select.with_index { |_, i| @parents[i] == i }
  end
end

def solution
  points = File.read('input08.txt').split("\n").map { |line| line.split(',').map(&:to_i) }

  uf = UnionFind.new(points.size)

  edges = []
  (0...(points.size - 1)).each do |i|
    x1, y1, z1 = points[i]
    ((i + 1)...points.size).each do |j|
      x2, y2, z2 = points[j]

      distance = ((x1 - x2)**2) + ((y1 - y2)**2) + ((z1 - z2)**2)
      edges << [distance, i, j]
    end
  end

  edges.sort_by!(&:first)

  unions = 0
  last_union = nil
  edges.each_with_index do |(_, a, b), index|
    pp uf.root_sizes.max(3).reduce(:*) if index == 1000

    next if !uf.union(a, b)

    last_union = [a, b]
    unions += 1
    break if unions == points.size - 1
  end

  pp points[last_union[0]][0] * points[last_union[1]][0]
end

solution
