# app/models/user.rb
class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { advocate: "advocate", admin: "admin", disabled: "disabled" }, default: :advocate

  # Bloquea el login si el rol es 'disabled'
  def active_for_authentication?
    super && !disabled?
  end

  def inactive_message
    disabled? ? :locked : super
  end
end