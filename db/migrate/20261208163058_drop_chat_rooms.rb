class DropChatRooms < ActiveRecord::Migration[7.2]
  def up
    drop_table :chat_rooms
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end