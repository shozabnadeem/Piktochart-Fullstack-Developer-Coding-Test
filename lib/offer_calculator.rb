# Calculates discounts based on special offers
class OfferCalculator
  def initialize(offers = default_offers)
    @offers = offers
  end

  def calculate_discount(items)
    total_discount = 0
    
    @offers.each do |offer|
      total_discount += offer.call(items)
    end
    
    total_discount
  end

  private

  def default_offers
    [
      # Buy one red widget, get the second half price
      lambda do |items|
        red_widgets = items.select { |item| item.code == 'R01' }
        pairs = red_widgets.count / 2
        
        if pairs > 0 && red_widgets.first
          # Get the actual price from the product and calculate half price
          red_widget_price = red_widgets.first.price_cents
          # $32.95 / 2 = 1647.5 -> round up to 1648 cents
          half_price = (red_widget_price / 2.0).ceil
          pairs * half_price
        else
          0 
        end
      end
    ]
  end
end