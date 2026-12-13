class RemoveManagerUserIdFromHospitals < ActiveRecord::Migration[7.2]
  def change
    remove_column :hospitals, :manager_user_id, :integer
  end
end
