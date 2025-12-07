# frozen_string_literal: true

def solution1
  rows = File.read('input06.txt').split("\n").map { |r| r.split(' ') }

  operators = rows[-1]

  total = rows[0..-2].transpose.each_with_index.sum do |row, index|
    row.map(&:to_i).reduce do |acc, operand|
      acc.send(operators[index], operand)
    end
  end

  pp total
end

def solution2
  rows = File.read('input06.txt').split("\n").map(&:chars).transpose.reverse

  total = 0
  operands = []
  in_progress = true
  rows.each do |row|
    if !in_progress
      in_progress = true
      next
    end

    operand = row[0..-2].join.to_i
    operands << operand

    if row[-1] != ' '
      total += operands.reduce do |acc, operand|
        acc.send(row[-1], operand)
      end

      operands = []
      in_progress = false
    end
  end

  pp total
end

solution1
solution2
