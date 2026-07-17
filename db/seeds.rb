puts "===== SEED START ====="

# ==========================
# データ初期化（必要なときだけコメントを外す）
# ==========================

# ActiveStorage::Blob.all.each(&:purge)
# Notification.delete_all
# Hospital.delete_all
# User.delete_all

# ActiveRecord::Base.connection.execute("ALTER TABLE hospitals AUTO_INCREMENT = 1")
# ActiveRecord::Base.connection.execute("ALTER TABLE users AUTO_INCREMENT = 1")

# ==========================
# 地域
# ==========================

regions = [
  "福島市",
  "郡山市",
  "会津若松市",
  "須賀川市",
  "いわき市",
  "相馬市"
]

image_paths = Dir[Rails.root.join("app/assets/images/hospitals/*")]

regions.each do |region|
  10.times do |i|
    hospital = Hospital.find_or_create_by!(
      name: "#{region}サンプル病院#{i + 1}"
    ) do |h|
      h.address = "#{region}〇〇町#{i + 1}-1"
      h.region = region
      h.phone_number = "03-1234-5678"
      h.emergency_transport = [true, false].sample
      h.emergency_updated_at = Time.current
      h.message = "現在、通常診療を行っています。"
      h.message_updated_at = Time.current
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

puts "===== SEED END ====="