class AddEmergencyTransportUpdatedAtToHospitals < ActiveRecord::Migration[7.2]
  def change
    add_column :hospitals, :emergency_transport_updated_at, :datetime
  end
end
