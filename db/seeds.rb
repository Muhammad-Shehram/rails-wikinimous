# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb
require 'faker'

puts "Cleaning database..."
Article.destroy_all

puts "Creating 10 fake articles..."

10.times do
  article = Article.create!(
    title: Faker::Book.title,
    content: Faker::Lorem.paragraphs(number: 6).join("\n\n")
  )
  puts "Created article: #{article.title}"
end

puts "Finished! You now have #{Article.count} articles in your wiki."
