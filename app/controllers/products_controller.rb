class ProductsController < ApplicationController
  skip_before_action :require_authentication, only: [:show]

  def show
    @product = Product.find_by(name: "The Sleep Upgrade™")

    unless @product
      redirect_to root_path, alert: "Product not found."
    end
  end
end

