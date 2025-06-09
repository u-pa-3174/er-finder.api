class AddHospitalIdToHospitals < ActiveRecord::Migration[7.2]
  def change
    add_column :hospitals, :hospital_id, :integer
  end
end
