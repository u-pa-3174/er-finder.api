require 'rails_helper'

RSpec.describe Hospital, type: :model do
  let!(:user_favorited) { User.create!(email: 'favorited_user@example.com', password: 'password123') }
  let!(:user_not_favorited) { User.create!(email: 'not_favorited_user@example.com', password: 'password123') }
  let!(:hospital) { Hospital.create!(name: 'Sample Hospital', address: 'Sample Address', emergency_transport: true) }

  before do
    # ユーザーが病院をお気に入りに登録する
    hospital.favorites.create!(user: user_favorited)
  end

  it 'お気に入り登録しているユーザーには緊急搬送情報変更時に通知が作成される' do
    # 緊急搬送情報を変更する
    hospital.update(emergency_transport: false)

    # お気に入りユーザーに通知が作成されていることを確認
    expect(Notification.where(user: user_favorited, hospital: hospital).count).to eq(1)
  end

  it 'お気に入り登録していないユーザーには緊急搬送情報変更時に通知が作成されない' do
    # 緊急搬送情報を変更する
    hospital.update(emergency_transport: false)

    # お気に入りしていないユーザーには通知が作成されていないことを確認
    expect(Notification.where(user: user_not_favorited, hospital: hospital).count).to eq(0)
  end
end
