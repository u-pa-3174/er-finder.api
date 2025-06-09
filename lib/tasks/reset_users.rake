namespace :db do
    desc "ユーザーデータを全部削除してIDを1にリセット"
    task reset_users: :environment do
      Favorite.delete_all
      Notification.delete_all
      User.delete_all
      ActiveRecord::Base.connection.execute("ALTER TABLE users AUTO_INCREMENT = 1")
      puts "ユーザー削除＆IDリセット完了！"
    end
  end
  