# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Hospital.delete_all
ActiveRecord::Base.connection.execute("ALTER TABLE users AUTO_INCREMENT = 1")

Hospital.create!(
  name: "福島市A病院",
  hospital_id: 1,
  image1: "https://images.unsplash.com/photo-1586773860383-dab5f3bc1bcc?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3wxNTgwfDB8MXxzZWFyY2h8MTAyfHxIb3NwaXRhbCUyMGFwcGVhcmFuY2V8ZW58MHx8fHwxNzQ2NTIwMTY5fDA&ixlib=rb-4.1.0&q=80&w=400",
  address: "福島県福島市〇〇町1-1",
  region: "福島市",
  phone_number: "03-1234-5678",
  emergency_transport: true,
  emergency_updated_at: Time.current,
  message: "現在、通常診療を行っています。",
  message_updated_at: Time.current
)
