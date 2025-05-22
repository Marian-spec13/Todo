class Todo < ApplicationRecord
    validates :title, presence: true, length: {minimum: 3}
    validates :description, presence: true, length: {minimum: 4}
    validates :status, presence: true
end
