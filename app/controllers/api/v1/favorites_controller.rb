class Api::V1::FavoritesController < ApplicationController
    before_action :authenticate_api_v1_user!


    def index
        @hospitals = Hospital.all
      render json: @hospitals
        @favorites = current_api_v1_user.favorites.includes(:hospital)
        render json: @favorites, each_serializer: FavoriteSerializer, status: :ok
      end
   
      
      def create
        hospital = Hospital.find(params[:hospital_id])
        favorite = current_api_v1_user.favorites.new(hospital_id: hospital.id)
    
        if favorite.save
          render json: { message: "Favorite created successfully" }, status: :created
        else
          render json: { errors: favorite.errors.full_messages }, status: :unprocessable_entity
        end
      end
    
      def destroy
        hospital = Hospital.find(params[:hospital_id])
        favorite = current_api_v1_user.favorites.find_by(hospital_id: hospital.id)
        
        if favorite
          favorite.destroy
          render json: { message: "Favorite deleted successfully" }, status: :no_content
        else
          render json: { message: "Favorite not found" }, status: :not_found
        end
      end
    end
      
  