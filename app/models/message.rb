class Message < ApplicationRecord
  # 送信者・受信者はUserモデル
  belongs_to :sender, class_name: "User"
  belongs_to :receiver, class_name: "User"
  belongs_to :user
  # メッセージが所属するチャットルーム
  belongs_to :chat_room

  # バリデーション
  validates :content, presence: true

  # オプション：チャットルーム内のメッセージ順を簡単に取得
  scope :ordered, -> { order(created_at: :asc) }
end
