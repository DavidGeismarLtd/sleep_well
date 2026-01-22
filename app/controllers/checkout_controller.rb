class CheckoutController < ApplicationController
  skip_before_action :require_authentication

  def show
    @product = Product.find_by(name: "The Sleep Upgrade™") || Product.active.first
  end

  def create
    product = Product.find(params[:product_id])
    purchase_type = params[:purchase_type] # 'one_time' or 'subscription'

    # Create or find user
    user = current_user || find_or_create_guest_user

    begin
      if purchase_type == "subscription"
        session = StripeService.create_subscription_checkout_session(
          user: user,
          price_id: product.stripe_price_id,
          success_url: checkout_success_url(session_id: "{CHECKOUT_SESSION_ID}"),
          cancel_url: upgrade_url
        )
      else
        session = StripeService.create_checkout_session(
          user: user,
          product: product,
          success_url: checkout_success_url(session_id: "{CHECKOUT_SESSION_ID}"),
          cancel_url: upgrade_url
        )
      end

      redirect_to session.url, allow_other_host: true
    rescue Stripe::StripeError => e
      redirect_to upgrade_path, alert: "Unable to process checkout. Please try again."
    end
  end

  def success
    session_id = params[:session_id]

    begin
      checkout_session = Stripe::Checkout::Session.retrieve(session_id)

      # Find or create user
      user = User.find_by(email: checkout_session.customer_details.email)
      unless user
        user = User.create!(
          email: checkout_session.customer_details.email,
          name: checkout_session.customer_details.name,
          password: SecureRandom.hex(16)
        )
      end

      # Log the user in
      session[:user_id] = user.id

      @order = user.orders.find_by(stripe_checkout_session_id: session_id)

      if @order
        render :success
      else
        redirect_to account_path, notice: "Thank you for your purchase!"
      end
    rescue Stripe::StripeError => e
      redirect_to upgrade_path, alert: "Unable to verify your purchase."
    end
  end

  private

  def find_or_create_guest_user
    email = params[:email]
    return nil unless email.present?

    User.find_or_initialize_by(email: email.downcase) do |user|
      user.password = SecureRandom.hex(16)
    end
  end
end

