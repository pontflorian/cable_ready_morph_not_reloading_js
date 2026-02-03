class Comment < ApplicationRecord
  enable_updates

  belongs_to :post
end
