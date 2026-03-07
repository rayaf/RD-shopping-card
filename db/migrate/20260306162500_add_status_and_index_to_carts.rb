class AddStatusAndIndexToCarts < ActiveRecord::Migration[7.1]
  def change
    add_column :carts, :status, :string, default: 'active', null: false

    add_index :carts, [:status, :updated_at]
  end
end
