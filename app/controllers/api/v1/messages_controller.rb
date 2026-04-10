module Api
  module V1
    class MessagesController < ApplicationController
      before_action :authenticate_api_v1_user!
      before_action :set_chat_room

      # GET /api/v1/chat_rooms/:chat_room_id/messages
      def index
        messages = @chat_room.messages.includes(:sender).order(:created_at)
        render json: messages.as_json(include: { sender: { only: [:id, :name] } })
      end

      # POST /api/v1/chat_rooms/:chat_room_id/messages
      def create
        receiver_id = (@chat_room.sender_id == current_api_v1_user.id) ? @chat_room.receiver_id : @chat_room.sender_id

        message = @chat_room.messages.new(
          sender_id: current_api_v1_user.id,
          receiver_id: receiver_id,
          content: params[:message][:content]
        )

        if message.save
          render json: message.as_json(include: { sender: { only: [:id, :name] } }), status: :created
        else
          render json: { errors: message.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def set_chat_room
        @chat_room = ChatRoom.find(params[:chat_room_id])
      end
    end
  end
end
