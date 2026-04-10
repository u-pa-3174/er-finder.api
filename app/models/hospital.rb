class Hospital < ApplicationRecord
  has_many :notifications, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :users
  has_one_attached :hospital_image

  
  after_update :notify_users_if_emergency_transport_changed

  def favorited_by?(user)
    favorites.exists?(user_id: user.id)
  end

  private

  def notify_users_if_emergency_transport_changed
    if saved_change_to_emergency_transport?
      favorites.includes(:user).each do |favorite|
        user = favorite.user
        notification = Notification.create(
          user: user,
          hospital: self,
          message: "#{name}の緊急搬送情報が更新されました",
        )

        NotificationChannel.broadcast_to(user, {
          message: notification.message,
          hospital_name: name,
        })
      end
    end
  end
end