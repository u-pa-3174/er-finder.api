class Api::V1::NotificationsController < ApplicationController
    before_action :authenticate_api_v1_user!
  
    def index
      notifications = current_api_v1_user.notifications.order(created_at: :desc)
      render json: notifications
    end
  end
  