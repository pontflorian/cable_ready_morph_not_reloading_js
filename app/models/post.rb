class Post < ApplicationRecord
    has_many :comments, dependent: :destroy, enable_updates: true
end
