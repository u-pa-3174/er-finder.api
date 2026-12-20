module Api
  module V1
    class HospitalsController < ApplicationController
      include Rails.application.routes.url_helpers

      before_action :authenticate_api_v1_user!, only: [:update]
      before_action :set_hospital, only: [:show, :update]
      before_action :authorize_hospital_admin!, only: [:show, :update]

      def index
        hospitals = Hospital.all

        # 検索
        if params[:name].present?
          hospitals = hospitals.where('name LIKE ?', "%#{params[:name]}%")
        end

        if params[:region].present?
          hospitals = hospitals.where(region: params[:region])
        end

        # ページネーション
        hospitals = hospitals.page(params[:page]).per(10)

        favorited_ids =
          current_api_v1_user ? current_api_v1_user.favorites.pluck(:hospital_id) : []

        # JSON整形
        hospitals_with_favorite_status = hospitals.map do |hospital|
          hospital.as_json.merge(
            is_favorited: favorited_ids.include?(hospital.id),
            image_url: hospital.hospital_image.attached? ? url_for(hospital.hospital_image) : nil
          )
        end

        render json: {
          hospitals: hospitals_with_favorite_status,
          total_pages: hospitals.total_pages,
          current_page: hospitals.current_page
        }
      end

      def show
        render json: @hospital.as_json.merge(
          image_url: @hospital.hospital_image.attached? ? url_for(@hospital.hospital_image) : nil
        )
      end

      def update
        if @hospital.update(hospital_params)
          render json: @hospital
        else
          render json: @hospital.errors, status: :unprocessable_entity
        end
      end

      private

      def set_hospital
        @hospital = Hospital.find(params[:id])
      end

      # ログイン中のユーザーが、この病院の管理者かどうか
      def authorize_hospital_admin!
        return if current_api_v1_user.hospital_id == @hospital.id

        render json: { error: "権限がありません" }, status: :forbidden
      end

      def hospital_params
        params.require(:hospital).permit(
          :name,
          :address,
          :phone_number,
          :emergency_transport,
          :message,
          :hospital_image
        )
      end
    end
  end
end