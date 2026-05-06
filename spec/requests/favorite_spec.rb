require 'rails_helper'

RSpec.describe 'Favorites', type: :request do
  let!(:user) { User.create!(email: 'testuser@example.com', password: 'password123') }
  let!(:hospital) { Hospital.create!(name: 'Sample Hospital', address: 'Sample Address') }

  before do
    @auth_headers = auth_headers(user)
  end

  describe 'POST /api/v1/hospitals/:id/favorites' do
    it '認証済みユーザーがお気に入りに追加できる' do
      post "/api/v1/hospitals/#{hospital.id}/favorites", headers: @auth_headers
      expect(response).to have_http_status(:created)
    end

    it '未認証のユーザーはお気に入りに追加できない' do
      post "/api/v1/hospitals/#{hospital.id}/favorites"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe 'DELETE /api/v1/hospitals/:id/favorites' do
    it '認証済みユーザーがお気に入りから削除できる' do
      post "/api/v1/hospitals/#{hospital.id}/favorites", headers: @auth_headers
      expect(response).to have_http_status(:created)

      favorite = Favorite.find_by(user: user, hospital: hospital)
      delete "/api/v1/hospitals/#{hospital.id}/favorites/#{favorite.id}", headers: @auth_headers
      expect(response).to have_http_status(:no_content)
    end

    it '未認証のユーザーはお気に入りから削除できない' do
      favorite = Favorite.create!(user: user, hospital: hospital)
      delete "/api/v1/hospitals/#{hospital.id}/favorites/#{favorite.id}"
      expect(response).to have_http_status(:unauthorized)
    end
  end
end