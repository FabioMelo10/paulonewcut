class CreateAppointments < ActiveRecord::Migration[7.2]
  def change
    create_table :appointments do |t|
      t.references :client, null: false, foreign_key: true
      t.references :service, null: false, foreign_key: true
      t.datetime :scheduled_at
      t.integer :status, default: 0, null: false
      t.text :notes
      t.decimal :charged_amount

      t.timestamps
    end
  end
end
