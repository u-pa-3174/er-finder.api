class AddRegionToHospitals < ActiveRecord::Migration[7.2]
  def change
    add_column :hospitals, :region, :string
  end
end
