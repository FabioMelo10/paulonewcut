class CreateClients < ActiveRecord::Migration[7.2]
  def change
    create_table :clients do |t|
      t.string :name
      t.string :phone
      t.date :birthday
      t.text :notes

      t.timestamps
    end
  end
end
