class Category < ApplicationRecord
  belongs_to :user
  has_many :tasks, dependent: :destroy
  validates :name, presence: true
  validates :description, length: { maximum: 30 }, allow_blank: true

  before_validation :set_default_description

  private
  def set_default_description
    self.description = ".........." if description.blank?
  end
end
