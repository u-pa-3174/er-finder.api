module Api
  module V1
    class HospitalsController < ApplicationController
      
      before_action :set_hospital, only: [:show, :update]

      def index
        hospitals = Hospital.all

        if params[:name].present?
          hospitals = hospitals.where('name LIKE ?', "%#{params[:name]}%")
        end
      
        if params[:region].present?
          hospitals = hospitals.where(region: params[:region])
        end

        favorited_ids = current_api_v1_user ? current_api_v1_user.favorites.pluck(:hospital_id) : []

        hospitals_with_favorite_status = hospitals.map do |hospital|
          hospital.as_json.merge(is_favorited: favorited_ids.include?(hospital.id))
        end

        render json: hospitals_with_favorite_status
      end
      

      def show
        render json: @hospital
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

      def hospital_params
        params.require(:hospital).permit(:name, :address, :emergency_transport)
      end
    end
  end
end
