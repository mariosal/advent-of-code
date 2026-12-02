class Array
  def powerset
    return to_enum(:powerset) unless block_given?
    1.upto(self.size) do |n|
      self.combination(n).each{|i| yield i}
    end
  end
end

def solution
  lines = File.read('input10.txt').split("\n").map { |line| line.split(' ') }

  i = 0
  s = lines.sum do |line|
    pp i
    i += 1
    indicator = line[0]
    buttons = line[1..-2]
    joltage_indicator = line[-1][1..-2].split(',').map(&:to_i)

    indicator = indicator[1..-2].chars.map { |c| c == '#' ? 1 : -1 }

    buttons.map! do |button|
      button[1..-2].split(',').map(&:to_i)
    end

    min = Float::INFINITY
    # buttons.powerset.each do |combination|
    #   next if !valid?(joltage_indicator, combination)
      min = [min, bfs2(joltage_indicator, buttons, min)].min
    # end
    pp min
    min
  end
  pp s
end

def bfs2(indicator, buttons, min)
  initial_state = Array.new(indicator.size, 0)

  q = []
  q << [initial_state, 0, 0]

  visited = Set.new
  visited << initial_state

  while !q.empty?
    current, depth, i = q.pop
    pp [current, depth, i]

    # return Float::INFINITY if depth >= min
    return depth if current == indicator
    next if i >= indicator.size

    buttons.each do |button|
      j = i
      new_indicator = press2(current, button)
      next if new_indicator.each_with_index.any? { |v, i| v > indicator[i] }
      next if visited.include?(new_indicator)
      next if current[j]==new_indicator[j]

      while j < indicator.size && new_indicator[j] == indicator[j]
        j += 1
      end

      visited << new_indicator
      q << [new_indicator, depth + 1, j]
    end
  end
  Float::INFINITY
end

def valid2?(joltage_indicator, combination_hash)
  combination_hash.all? { |index, count|
    joltage_indicator[index] < count
  }
end

def valid?(joltage_indicator, combination)
  combination.flatten.uniq.size == joltage_indicator.size
end

def bfs(indicator, buttons)
  initial_state = Array.new(indicator.size, -1)

  q = Queue.new
  q << [initial_state, 0]

  visited = Set.new
  visited << initial_state

  while !q.empty?
    current, depth = q.pop

    return depth if current == indicator

    buttons.each do |button|
      new_indicator = press(current, button)
      next if visited.include?(new_indicator)

      visited << new_indicator
      q << [new_indicator, depth + 1]
    end
  end
end

def press2(indicator, button)
  new_indicator = indicator.dup
  button.each do |index|
    new_indicator[index] += 1
  end
  new_indicator
end

def press(indicator, button)
  new_indicator = indicator.dup
  button.each do |index|
    new_indicator[index] *= -1
  end
  new_indicator
end

solution
