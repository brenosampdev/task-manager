class Category < ApplicationRecord
  belongs_to :user
  has_many :tasks, dependent: :destroy
  validates :title, presence: true, length: { minimum: 5, maximum: 20 }, uniqueness: { scope: :user_id, case_sensitive: false }
  validates :description, presence: true, length: { maximum: 100 }
end
