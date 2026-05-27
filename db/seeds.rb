# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


require 'faker'

Restaurant.destroy_all

categories = [ "chinese", "italian", "japanese", "french", "belgian" ]
ratings = [ 0..5 ]
5.times do
  r = Restaurant.new(name: Faker::Restaurant.name, address: Faker::Address.city, phone_number: Faker::Number.number(digits: 10), category: categories.sample)
  r.save

  Review.new(restaurant: r, content: Faker::Lorem.sentence, rating: ratings.sample)
end
