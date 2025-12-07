# frozen_string_literal: true

def solution
  banks = File.read('input03.txt').split("\n").map { |line| line.chars.map(&:to_i) }

  pp(banks.sum { |bank| joltage(bank, 2) })
  pp(banks.sum { |bank| joltage(bank, 12) })
end

def joltage(bank, digits, index = 0)
  return 0 if digits == 0

  max = -1
  max_index = -1
  (index...(bank.size - (digits - 1))).each do |i|
    if max < bank[i]
      max = bank[i]
      max_index = i
    end
  end

  (max * (10**(digits - 1))) + joltage(bank, digits - 1, max_index + 1)
end

solution
