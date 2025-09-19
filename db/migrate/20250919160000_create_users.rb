class CreateUsers < ActiveRecord::Migration[6.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :phone_number, null: false
      t.text :description

      t.timestamps
    end
  end
end
