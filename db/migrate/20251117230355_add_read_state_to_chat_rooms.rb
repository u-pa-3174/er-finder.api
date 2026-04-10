class AddReadStateToChatRooms < ActiveRecord::Migration[7.2]
  def change
    add_column :chat_rooms, :last_read_sender_at, :datetime
    add_column :chat_rooms, :last_read_receiver_at, :datetime
  end
end
