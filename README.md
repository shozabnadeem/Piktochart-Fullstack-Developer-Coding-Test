# Acme Widget Co - Shopping Basket

A Ruby implementation of a shopping basket system for Acme Widget Co.

## Products

- Red Widget (R01): $32.95
- Green Widget (G01): $24.95  
- Blue Widget (B01): $7.95

## Delivery Rules

- Orders under $50: $4.95 delivery
- Orders under $90: $2.95 delivery
- Orders $90 or more: Free delivery

## Special Offers

- Buy one red widget, get the second half price

## Usage

```ruby
require_relative 'lib/basket'

# Initialize basket with catalogue, delivery rules, and offers
basket = Basket.new

# Add products
basket.add('R01')
basket.add('G01')

# Get total
puts basket.total # => "60.85"
```

## Running Tests

```bash
ruby test/basket_test.rb
```

## Assumptions

1. Product codes are case-sensitive
2. Prices are stored and calculated in cents to avoid floating point precision issues
3. Special offers are applied before delivery charges
4. The "buy one red widget, get second half price" offer applies to pairs of red widgets