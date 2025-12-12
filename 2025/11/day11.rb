def solution
  edges = Hash.new { |h, k| h[k] = [] }
  File.read('input11.txt').split("\n").map do |line|
    parts = line.split
    source = parts[0][0..-2]
    destinations = parts[1..]

    edges[source] = destinations
  end

  pp dfs(edges, 'you', [])
  pp dfs(edges, 'svr', %w[fft dac])
end

def dfs(edges, node, middle_points, memo = Hash.new { |h, k| h[k] = {} })
  return memo[node][middle_points] if memo.key?(node) && memo[node].key?(middle_points)

  return memo[node][middle_points] = 1 if node == 'out' && middle_points.empty?

  memo[node][middle_points] = edges[node].sum do |neighbor|
    new_middle = middle_points
    new_middle = middle_points.reject { |m| m == neighbor } if middle_points.include?(neighbor)

    dfs(edges, neighbor, new_middle, memo)
  end
end

solution
