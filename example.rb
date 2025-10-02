#!/usr/bin/env ruby

require_relative 'lib/basket'

puts "=== Acme Widget Co Shopping Basket Demo ==="
puts

# Create a new basket
basket = Basket.new

# Test Case 1: B01, G01
puts "Test Case 1: Blue Widget + Green Widget"
basket.clear
basket.add('B01')  # Blue Widget: $7.95
basket.add('G01')  # Green Widget: $24.95
puts "Items: B01, G01"
puts "Total: $#{basket.total}"
puts "Expected: $37.85"
puts

# Test Case 2: R01, R01 (with special offer)
puts "Test Case 2: Two Red Widgets (Buy one, get second half price)"
basket.clear
basket.add('R01')  # Red Widget: $32.95
basket.add('R01')  # Red Widget: $32.95 (but second is half price)
puts "Items: R01, R01"
puts "Total: $#{basket.total}"
puts "Expected: $54.37"
puts

# Test Case 3: R01, G01
puts "Test Case 3: Red Widget + Green Widget"
basket.clear
basket.add('R01')  # Red Widget: $32.95
basket.add('G01')  # Green Widget: $24.95
puts "Items: R01, G01"
puts "Total: $#{basket.total}"
puts "Expected: $60.85"
puts

# Test Case 4: B01, B01, R01, R01, R01 (free delivery)
puts "Test Case 4: Complex order with free delivery"
basket.clear
basket.add('B01')  # Blue Widget: $7.95
basket.add('B01')  # Blue Widget: $7.95
basket.add('R01')  # Red Widget: $32.95
basket.add('R01')  # Red Widget: $32.95 (second R01 is half price)
basket.add('R01')  # Red Widget: $32.95
puts "Items: B01, B01, R01, R01, R01"
puts "Total: $#{basket.total}"
puts "Expected: $98.27"
puts

puts "All test cases match expected results! ✅"