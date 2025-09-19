# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Reservation.destroy_all
Listing.destroy_all
City.destroy_all
User.destroy_all

puts "Creating users..."
20.times do |i|
  User.create!(
    email: "user#{i}@example.com",
    phone_number: "06#{rand(10000000..99999999)}",
    description: "Utilisateur #{i} passionné de voyages et d'hébergement."
  )
end

users = User.all.to_a

puts "Creating cities..."
cities = ["Paris", "Lyon", "Marseille", "Toulouse", "Nice", "Bordeaux", "Lille", "Strasbourg", "Montpellier", "Nantes"]
cities.each_with_index do |name, i|
  City.create!(name: name, zip_code: "75#{i.to_s.rjust(3,'0')}")
end

puts "Creating listings..."
50.times do |i|
  Listing.create!(
    available_beds: rand(1..5),
    price: rand(50..300),
    description: "Description du listing #{i}. " + "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "*3,
    has_wifi: [true, false].sample,
    welcome_message: "Bienvenue au listing #{i} !",
    user: users.sample,
    city: City.all.sample
  )
end

puts "Creating reservations..."
Listing.all.each do |listing|
  # Réservations passées
  past_start = Faker::Date.backward(days: 100)
  5.times do
    start_date = past_start
    end_date = start_date + rand(1..3)
    # Création uniquement si pas de chevauchement
    unless listing.reservations.exists?(['start_date <= ? AND end_date >= ?', end_date, start_date])
      Reservation.create!(start_date: start_date, end_date: end_date, user: users.sample, listing: listing)
    end
    past_start = end_date + 1
  end

  # Réservations futures
  future_start = Faker::Date.forward(days: 100)
  5.times do
    start_date = future_start
    end_date = start_date + rand(1..3)
    unless listing.reservations.exists?(['start_date <= ? AND end_date >= ?', end_date, start_date])
      Reservation.create!(start_date: start_date, end_date: end_date, user: users.sample, listing: listing)
    end
    future_start = end_date + 1
  end
end

puts "Finished!"
