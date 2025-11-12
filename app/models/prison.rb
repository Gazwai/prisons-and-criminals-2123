class Prison < ApplicationRecord
  has_many :criminals, dependent: :destroy
end
