class WaitlistController < ApplicationController
  skip_before_action :require_authentication

  def index
    # Landing page
  end

  def create
    @entry = WaitlistEntry.new(waitlist_params)

    if @entry.save
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "waitlist_form",
            partial: "waitlist/success"
          )
        end
        format.html { redirect_to root_path, notice: "You're on the list. We'll be in touch." }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "waitlist_form",
            partial: "waitlist/form",
            locals: { entry: @entry }
          ), status: :unprocessable_entity
        end
        format.html { render :index, status: :unprocessable_entity }
      end
    end
  end

  private

  def waitlist_params
    params.require(:waitlist_entry).permit(:email).merge(
      source: params[:utm_source] || params[:ref] || "direct"
    )
  end
end

