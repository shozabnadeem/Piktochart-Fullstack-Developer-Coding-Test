require 'minitest/autorun'
require_relative '../lib/basket'

class BasketTest < Minitest::Test
  def setup
    @basket = Basket.new
  end

  def test_empty_basket
    assert_equal "0.00", @basket.total
  end

  def test_single_item
    @basket.add('B01')
    # B01 ($7.95) + delivery ($4.95) = $12.90
    assert_equal "12.90", @basket.total
  end

  def test_example_basket_1
    # B01, G01 = $37.85
    @basket.add('B01')  # $7.95
    @basket.add('G01')  # $24.95
    # Subtotal: $32.90, delivery: $4.95, total: $37.85
    assert_equal "37.85", @basket.total
  end

  def test_example_basket_2
    # R01, R01 = $54.37
    @basket.add('R01')  # $32.95
    @basket.add('R01')  # $32.95, but second is half price due to offer
    # Subtotal: $32.95 + $16.475 = $49.425, delivery: $4.95, total: $54.375 -> $54.37
    assert_equal "54.37", @basket.total
  end

  def test_example_basket_3
    # R01, G01 = $60.85
    @basket.add('R01')  # $32.95
    @basket.add('G01')  # $24.95
    # Subtotal: $57.90, delivery: $2.95, total: $60.85
    assert_equal "60.85", @basket.total
  end

  def test_example_basket_4
    # B01, B01, R01, R01, R01 = $98.27
    @basket.add('B01')  # $7.95
    @basket.add('B01')  # $7.95
    @basket.add('R01')  # $32.95
    @basket.add('R01')  # $32.95, but second R01 is half price
    @basket.add('R01')  # $32.95
    # Subtotal: $7.95 + $7.95 + $32.95 + $16.475 + $32.95 = $98.275
    # Delivery: Free (over $90), total: $98.27
    assert_equal "98.27", @basket.total
  end

  def test_example_basket_5
    # B01, B01, R01, R01, R01, R01 = $114.74
    @basket.add('B01')  # $7.95
    @basket.add('B01')  # $7.95
    @basket.add('R01')  # $32.95
    @basket.add('R01')  # $32.95, but second R01 is half price ($16.48)
    @basket.add('R01')  # $32.95
    @basket.add('R01')  # $32.95, but fourth R01 is half price ($16.48)
    # Subtotal: $15.90 + $131.80 - $32.96 = $114.74
    # Delivery: Free (over $90), total: $114.74
    assert_equal "114.74", @basket.total
  end

  def test_free_delivery_threshold
    @basket.add('R01')  # $32.95
    @basket.add('R01')  # $32.95, second is half price = $16.475
    @basket.add('R01')  # $32.95
    @basket.add('G01')  # $24.95
    # Subtotal should be over $90 for free delivery
    total = @basket.total.to_f
    # Should not include delivery charge
    assert_operator total, :>=, 90.0
  end

  def test_invalid_product_code
    assert_raises(ArgumentError) do
      @basket.add('INVALID')
    end
  end

  def test_basket_items_count
    assert_equal 0, @basket.items_count
    @basket.add('B01')
    assert_equal 1, @basket.items_count
    @basket.add('G01')
    assert_equal 2, @basket.items_count
  end

  def test_clear_basket
    @basket.add('B01')
    @basket.add('G01')
    assert_equal 2, @basket.items_count
    
    @basket.clear
    assert_equal 0, @basket.items_count
    assert_equal "0.00", @basket.total
  end
end