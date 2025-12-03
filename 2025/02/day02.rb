# frozen_string_literal: true

def solution
  input = File.read('input02.txt').split("\n").flat_map { |line|
    line.split(',')
  }.map { |range| range.split('-').map(&:to_i) }

  pp invalid_ids(input, method(:repeated1?)).sum
  pp invalid_ids(input, method(:repeated2?)).sum
end

def repeated1?(num)
  num = num.to_s
  n = num.size

  n.even? && num[0..((n / 2) - 1)] == num[(n / 2)..]
end

def repeated2?(num)
  num = num.to_s
  n = num.size

  (1...n).any? do |times|
    pattern = num[0..(times - 1)]

    pattern * (n / times) == num
  end
end

def invalid_ids(input, repeated_method)
  input.flat_map do |range1, range2|
    (range1..range2).select do |num|
      repeated_method.call(num)
    end
  end
end

solution
