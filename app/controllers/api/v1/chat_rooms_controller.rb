module Api
  module V1
    class ChatRoomsController < ApplicationController
      before_action :authenticate_api_v1_user!

      # ============================
      # チャットルーム一覧（LINE風）
      # 最新メッセージ + 未読件数
      # ============================
      def index
        rooms = ChatRoom
          .joins(:messages)
          .includes(:messages, :sender, :receiver)
          .where("chat_rooms.sender_id = ? OR chat_rooms.receiver_id = ?", current_api_v1_user.id, current_api_v1_user.id)
          .distinct
          .order("chat_rooms.updated_at DESC")

        render json: rooms.map { |room|
          # 最新メッセージ
          last = room.messages.order(created_at: :desc).first

          # 自分が sender か receiver か
          is_sender = room.sender_id == current_api_v1_user.id

          # 最後に読んだ時間
          last_read = is_sender ? room.last_read_sender_at : room.last_read_receiver_at

          # 未読件数（相手からのメッセージで、既読時間より後のもの）
          unread_count = room.messages
            .where.not(user_id: current_api_v1_user.id)
            .where("created_at > ?", last_read || Time.at(0))
            .count

          {
            id: room.id,
            sender: room.sender.slice(:id, :name, :email),
            receiver: room.receiver.slice(:id, :name, :email),
            last_message: last&.content,
            last_time: last&.created_at,
            unread_count: unread_count
          }
        }
      end

      # ============================
      # チャットルーム詳細（全メッセージ）
      # 開いた瞬間に既読更新
      # ============================
      def show
        room = ChatRoom.includes(:messages).find(params[:id])

        # 誰として開いたかで既読時間を更新
        if room.sender_id == current_api_v1_user.id
          room.update(last_read_sender_at: Time.current)
        else
          room.update(last_read_receiver_at: Time.current)
        end

        render json: room.messages.order(:created_at).as_json(
          include: {
            user: { only: [:id, :name, :email] }
          }
        )
      end

      # ============================
      # チャットルーム作成 or 既存取得
      # ============================
      def create
        receiver = User.find(params[:receiver_id])

        room = ChatRoom.find_by(
          sender_id: current_api_v1_user.id, receiver_id: receiver.id
        ) || ChatRoom.find_by(
          sender_id: receiver.id, receiver_id: current_api_v1_user.id
        )

        room ||= ChatRoom.create!(
          sender: current_api_v1_user,
          receiver: receiver,
          last_read_sender_at: Time.current,
          last_read_receiver_at: Time.current
        )

        render json: { id: room.id }
      end
    end
  end
end
