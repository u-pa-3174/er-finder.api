require 'rails_helper'

RSpec.describe 'Notifications', type: :request do

  let!(:user) { create(:user) }
  let!(:hospital) { create(:hospital) }

  describe 'GET /api/v1/notifications' do

    it '認証済みユーザーが通知一覧を取得できる' do
      Notification.create!(user: user, hospital: hospital, message: 'テスト通知')
      get '/api/v1/notifications', headers: auth_headers(user)
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json.length).to eq(1)
    end

    it '未認証ユーザーは通知を取得できない' do
      get '/api/v1/notifications'
      expect(response).to have_http_status(:unauthorized)
    end

    it '自分の通知だけ取得できる' do
      other_user = create(:user)
      Notification.create!(user: user, hospital: hospital, message: '自分の通知')
      Notification.create!(user: other_user, hospital: hospital, message: '他人の通知')
      get '/api/v1/notifications', headers: auth_headers(user)
      json = JSON.parse(response.body)
      expect(json.length).to eq(1)
    end

  end

end