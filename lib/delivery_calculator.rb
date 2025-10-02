# Calculates delivery charges based on order total
class DeliveryCalculator
  def initialize(rules = default_rules)
    # Sort by threshold descending so we can find the highest applicable rule first
    @rules = rules.sort_by { |rule| -rule[:threshold] }
  end

  def calculate(subtotal_cents)
    # Find the first (highest) rule where subtotal meets the threshold
    applicable_rule = @rules.find { |rule| subtotal_cents >= rule[:threshold] }
    applicable_rule ? applicable_rule[:charge] : 0
  end

  private

  def default_rules
    [
      { threshold: 0, charge: 495 },      # Under $50: $4.95
      { threshold: 5000, charge: 295 },   # Under $90: $2.95  
      { threshold: 9000, charge: 0 }      # $90+: Free
    ]
  end
end