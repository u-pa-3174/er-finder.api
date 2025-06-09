require 'rails_helper'

RSpec.describe 'Favorites', type: :request do
  let!(:user) { User.create!(email: 'testuser@example.com', password: 'password123') }
  let!(:hospital) { Hospital.create!(name: 'Sample Hospital', address: 'Sample Address') }

  before do
    # 認証トークンを設定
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
      # まず、お気に入りに追加
      post "/api/v1/hospitals/#{hospital.id}/favorites", headers: @auth_headers
      expect(response).to have_http_status(:created)

      # お気に入りから削除
      delete "/api/v1/hospitals/#{hospital.id}/favorites", headers: @auth_headers
      expect(response).to have_http_status(:no_content) # 204 No Content に修正
    end

    it '未認証のユーザーはお気に入りから削除できない' do
      delete "/api/v1/hospitals/#{hospital.id}/favorites"
      expect(response).to have_http_status(:unauthorized)
    end
  end
end
