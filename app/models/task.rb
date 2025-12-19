class Task < ApplicationRecord
  has_many :tests
  has_many :solutions
end
