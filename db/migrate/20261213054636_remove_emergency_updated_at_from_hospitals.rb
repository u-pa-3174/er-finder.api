class RemoveEmergencyUpdatedAtFromHospitals < ActiveRecord::Migration[7.2]
  def change
    remove_column :hospitals, :emergency_updated_at, :datetime
  end
end