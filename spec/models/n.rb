require 'rails_helper'

RSpec.describe Hospital, type: :model do
  let!(:user_favorited) { create(:user, email: 'favorited_user@example.com') }
  let!(:user_not_favorited) { create(:user, email: 'not_favorited_user@example.com') }
  let!(:hospital) { create(:hospital, emergency_transport: true) }

  before do
    # ユーザーが病院をお気に入りに登録する
    create(:favorite, user: user_favorited, hospital: hospital)
  end

  it 'お気に入り登録しているユーザーには緊急搬送情報変更時に通知が作成される' do
    hospital.update(emergency_transport: false)

    expect(Notification.where(user: user_favorited, hospital: hospital).count).to eq(1)
  end

  it 'お気に入り登録していないユーザーには緊急搬送情報変更時に通知が作成されない' do
    hospital.update(emergency_transport: false)

    expect(Notification.where(user: user_not_favorited, hospital: hospital).count).to eq(0)
  end
end
