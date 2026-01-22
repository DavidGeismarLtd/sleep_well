class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.integer :price_cents, null: false, default: 0
      t.string :stripe_price_id
      t.string :stripe_product_id
      t.string :product_type, null: false, default: 'one_time'
      t.boolean :active, default: true, null: false

      t.timestamps
    end

    add_index :products, :stripe_price_id
    add_index :products, :stripe_product_id
    add_index :products, :active
  end
end

