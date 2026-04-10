class AddManagerUserIdToHospitals < ActiveRecord::Migration[7.2]
  def change
    add_column :hospitals, :manager_user_id, :integer
  end
end
