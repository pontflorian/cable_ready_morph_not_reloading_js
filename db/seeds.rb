# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Post.destroy_all

post1 = Post.create(id: 1, title: 'New Post', content: 'This is the content of the new post.')
post2 = Post.create(id: 2, title: 'New Post', content: 'This is the content of the new post.')

post1.comments.create(
  [
    { content: 'Great post!' },
    { content: 'Thanks for sharing.' },
    { content: 'Very informative.' }
  ]
)

post2.comments.create(
  [
    { content: 'Great second post!' },
    { content: 'Thanks for sharing for a second time.' },
    { content: 'Very informative again.' }
  ]
)
