class Point < ApplicationRecord
  belongs_to :user

  validates :name, presence: true
  validates :lonlat, presence: true

  def longitude
    lonlat.x
  end

  def latitude
    lonlat.y
  end
end
