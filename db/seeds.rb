puts "===== SEED START ====="
ActiveStorage::Blob.all.each(&:purge)
Notification.delete_all
Hospital.delete_all

# IDリセット（MySQL）
ActiveRecord::Base.connection.execute("ALTER TABLE hospitals AUTO_INCREMENT = 1")

regions = [
  "福島市",
  "郡山市",
  "会津若松市",
  "須賀川市",
  "いわき市",
  "相馬市"
]

regions.each do |region|
  10.times do |i|
    Hospital.create!(
      name: "#{region}サンプル病院#{i + 1}",
      image1: "https://images.unsplash.com/photo-1586773860383-dab5f3bc1bcc?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=400",
      address: "#{region}〇〇町#{i + 1}-1",
      region: region,
      phone_number: "03-1234-5678",
      emergency_transport: [true, false].sample, # ランダム
      emergency_updated_at: Time.current,
      message: "現在、通常診療を行っています。",
      message_updated_at: Time.current
    )
  end
end

puts "===== SEED END ====="