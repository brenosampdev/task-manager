class Task < ApplicationRecord
  enum :status, {
    pending: 0,
    completed: 1
  }, default: :pending
  enum :priority, {
    low: 0,
    medium: 1,
    high: 2,
    highest: 3
  }

  belongs_to :category

  validates :title, presence: true, length: { minimum: 2, maximum: 30 }
  validates :description, presence: true, length: { maximum: 140 }
  validates :priority, presence: true

  validate :due_date_cannot_be_in_the_past, if: :due_date_changed?

  private

  def due_date_cannot_be_in_the_past
    if due_date.present? && due_date < Date.today
      errors.add(:due_date, :in_the_past)
    end
  end
end
