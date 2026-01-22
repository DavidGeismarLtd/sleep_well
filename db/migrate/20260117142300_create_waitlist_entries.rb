class CreateWaitlistEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :waitlist_entries do |t|
      t.string :email, null: false
      t.string :source
      t.boolean :converted, default: false, null: false
      t.datetime :converted_at

      t.timestamps
    end

    add_index :waitlist_entries, :email, unique: true
    add_index :waitlist_entries, :converted
  end
end

