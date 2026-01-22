class PasswordsController < ApplicationController
  skip_before_action :require_authentication, only: [ :new, :create, :edit, :update ]

  def new
    # Request password reset form
  end

  def create
    user = User.find_by(email: params[:email]&.downcase)

    if user
      # TODO: Send password reset email
      # PasswordMailer.reset(user).deliver_later
    end

    # Always show success message to prevent email enumeration
    redirect_to login_path, notice: "If that email exists, we've sent password reset instructions."
  end

  def edit
    # Password reset form (accessed via token in email)
    # TODO: Implement token-based password reset
  end

  def update
    # Update password
    # TODO: Implement token-based password reset
  end
end

