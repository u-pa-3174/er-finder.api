# frozen_string_literal: true

class User < ActiveRecord::Base
  belongs_to :hospital, optional: true
  has_many :notifications, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :sent_messages, class_name: "Message", foreign_key: :user_id
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  include DeviseTokenAuth::Concerns::User
end
