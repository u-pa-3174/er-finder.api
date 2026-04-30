require 'rails_helper'

RSpec.describe 'Hospitals', type: :request do

  describe 'GET /api/v1/hospitals' do

    it '病院一覧が取得できる' do
      create_list(:hospital, 3)
      get '/api/v1/hospitals'
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['hospitals'].length).to eq(3)
    end

    it 'ページネーションが機能する' do
      create_list(:hospital, 15)
      get '/api/v1/hospitals', params: { page: 1 }
      json = JSON.parse(response.body)
      expect(json['hospitals'].length).to be <= 10
      expect(json['total_pages']).to be >= 2
    end

    it '地域で絞り込める' do
      create(:hospital, region: '福島市')
      create(:hospital, region: '郡山市')
      get '/api/v1/hospitals', params: { region: '福島市' }
      json = JSON.parse(response.body)
      expect(json['hospitals'].length).to eq(1)
    end

    it '名前で絞り込める' do
      create(:hospital, name: '福島中央病院')
      create(:hospital, name: '郡山総合病院')
      get '/api/v1/hospitals', params: { name: '福島' }
      json = JSON.parse(response.body)
      expect(json['hospitals'].length).to eq(1)
    end

  end

end