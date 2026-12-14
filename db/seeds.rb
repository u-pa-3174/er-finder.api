puts "SEED START"

# 消したいときだけ RESET_SEED=true を付けて実行する
if ENV["RESET_SEED"] == "true"
  puts "データ初期化"
  ActiveStorage::Blob.all.each(&:purge)

  Notification.delete_all
  Favorite.delete_all
  Hospital.delete_all
  User.delete_all

  case ActiveRecord::Base.connection.adapter_name
  when "Mysql2"
    %w[notifications favorites hospitals users].each do |t|
      ActiveRecord::Base.connection.execute("ALTER TABLE #{t} AUTO_INCREMENT = 1")
    end
  when "PostgreSQL"
    %w[notifications favorites hospitals users].each do |t|
      ActiveRecord::Base.connection.reset_pk_sequence!(t)
    end
  end
end

regions = ["福島市", "郡山市", "会津若松市", "須賀川市", "いわき市", "相馬市"]

image_paths = Dir[Rails.root.join("app/assets/images/hospitals/*")]
puts "画像フォルダが空です" if image_paths.empty?

regions.each do |region|
  10.times do |i|
    hospital = Hospital.find_or_create_by!(name: "#{region}サンプル病院#{i + 1}") do |h|
      h.address = "#{region}〇〇町#{i + 1}-1"
      h.region = region
      h.phone_number = "03-1234-5678"
      h.emergency_transport = true
      h.emergency_transport_updated_at = Time.current
      h.message = "現在受け入れ可能です。"
    end

    if image_paths.any? && !hospital.hospital_image.attached?
      image_path = image_paths.sample
      hospital.hospital_image.attach(
        io: File.open(image_path),
        filename: File.basename(image_path),
        content_type: "image/png"
      )
    end
  end
end

# デモアカウント
demo_password = "aaa111"
User.find_or_create_by!(email: "test1@test.com") do |u|
  u.name = "デモユーザー"
  u.password = demo_password
  u.password_confirmation = demo_password
end

sample_hospital = Hospital.find_by!(name: "福島市サンプル病院1")
User.find_or_create_by!(email: "test2@test.com") do |u|
  u.name = "デモ病院管理者"
  u.password = demo_password
  u.password_confirmation = demo_password
  u.hospital_id = sample_hospital.id
end

puts "SEED END"