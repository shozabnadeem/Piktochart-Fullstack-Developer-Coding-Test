require_relative 'product_catalogue'
require_relative 'delivery_calculator'
require_relative 'offer_calculator'

# Main basket class that handles adding items and calculating totals
class Basket
  def initialize(catalogue: nil, delivery_calculator: nil, offer_calculator: nil)
    @catalogue = catalogue || ProductCatalogue.new
    @delivery_calculator = delivery_calculator || DeliveryCalculator.new
    @offer_calculator = offer_calculator || OfferCalculator.new
    @items = []
  end

  def add(product_code)
    product = @catalogue.find(product_code)
    raise ArgumentError, "Product #{product_code} not found" unless product
    
    @items << product
  end

  def total
    return "0.00" if @items.empty?
    
    subtotal_cents = calculate_subtotal
    discount_cents = @offer_calculator.calculate_discount(@items)
    discounted_subtotal = subtotal_cents - discount_cents
    delivery_cents = @delivery_calculator.calculate(discounted_subtotal)
    
    total_cents = discounted_subtotal + delivery_cents
    format_price(total_cents)
  end

  def items_count
    @items.length
  end

  def clear
    @items.clear
  end

  private

  def calculate_subtotal
    @items.sum(&:price_cents)
  end

  def format_price(cents)
    sprintf("%.2f", cents / 100.0)
  end
end