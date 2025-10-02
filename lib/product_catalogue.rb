require_relative 'product'

# Manages the product catalog
class ProductCatalogue
  def initialize(products = default_products)
    @products = products.each_with_object({}) do |product, hash|
      hash[product.code] = product
    end
  end

  def find(code)
    @products[code]
  end

  def exists?(code)
    @products.key?(code)
  end

  private

  def default_products
    [
      Product.new('R01', 'Red Widget', 3295),    # $32.95
      Product.new('G01', 'Green Widget', 2495),  # $24.95
      Product.new('B01', 'Blue Widget', 795)     # $7.95
    ]
  end
end