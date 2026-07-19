puts "===== SEED START ====="

# ==========================
# データ初期化
# ==========================
ActiveStorage::Blob.all.each(&:purge)
Notification.delete_all
Hospital.delete_all
User.delete_all

# IDリセット（MySQL）
ActiveRecord::Base.connection.execute("ALTER TABLE hospitals AUTO_INCREMENT = 1")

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

# ==========================
# 画像取得（ここ重要）
# ==========================
image_paths = Dir[Rails.root.join('app/assets/images/hospitals/*')]

# 画像がない場合エラー防止
if image_paths.empty?
  puts "⚠️ 画像フォルダが空です"
end

# ==========================
# データ作成
# ==========================
regions.each do |region|
  10.times do |i|
    hospital = Hospital.create!(
      name: "#{region}サンプル病院#{i + 1}",
      address: "#{region}〇〇町#{i + 1}-1",
      region: region,
      phone_number: "03-1234-5678",
      emergency_transport: [true, false].sample,
      emergency_updated_at: Time.current,
      message: "現在、通常診療を行っています。",
      message_updated_at: Time.current
    )

    # ==========================
    # 画像ランダム付与
    # ==========================
    if image_paths.any?
      image_path = image_paths.sample

      hospital.hospital_image.attach(
        io: File.open(image_path),
        filename: File.basename(image_path),
        content_type: "image/png" # jpgならこれ
      )
    end
  end
end

puts "===== SEED END ====="