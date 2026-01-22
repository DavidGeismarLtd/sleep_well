module Admin
  class WaitlistEntriesController < BaseController
    def index
      @entries = WaitlistEntry.recent.page(params[:page]).per(50)

      if params[:converted].present?
        @entries = params[:converted] == "true" ? @entries.converted : @entries.unconverted
      end
    end

    def destroy
      @entry = WaitlistEntry.find(params[:id])
      @entry.destroy

      redirect_to admin_waitlist_entries_path, notice: "Entry removed."
    end

    def export
      @entries = WaitlistEntry.all

      respond_to do |format|
        format.csv do
          send_data generate_csv(@entries), filename: "waitlist-#{Date.today}.csv"
        end
      end
    end

    private

    def generate_csv(entries)
      require "csv"

      CSV.generate(headers: true) do |csv|
        csv << [ "Email", "Source", "Converted", "Created At" ]

        entries.each do |entry|
          csv << [
            entry.email,
            entry.source,
            entry.converted,
            entry.created_at.strftime("%Y-%m-%d %H:%M")
          ]
        end
      end
    end
  end
end

