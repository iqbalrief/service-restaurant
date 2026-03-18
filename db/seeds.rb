require 'faker'

puts "Cleaning old data..."
MenuItem.destroy_all
Restaurant.destroy_all

puts "Creating new restaurants and menu items..."

10.times do
  Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    phone: Faker::PhoneNumber.phone_number,
    opening_hours: "08:00 - 22:00"
  )
end

Restaurant.all.each do |restaurant|
  5.times do
    restaurant.menu_items.create!(
      name: Faker::Food.dish,
      price: rand(5000..50000),
      category: ["main", "drink", "dessert"].sample
    )
  end
end

puts "Seed data created!"