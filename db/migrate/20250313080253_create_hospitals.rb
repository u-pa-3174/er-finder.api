class CreateHospitals < ActiveRecord::Migration[7.2]
  def change
    create_table :hospitals do |t|
      t.string :name
      t.text :image1
      t.string :address
      t.string :phone_number
      t.boolean :emergency_transport
      t.datetime :emergency_updated_at
      t.text :message
      t.datetime :message_updated_at

      t.timestamps
    end
  end
end
