Property.destroy_all
Property.create(
  title: "A Beautiful Brazilian Villa",
  description: "Relax in this canopy-filled Brazilian villa, surrounded by lush jungle and tranquility.",
  address: "1130 Dallas Lane, Brazil",
  price_per_night: 100,
  max_guests: 22,
  image: "https://images.unsplash.com/photo-1580587771525-78b9dba3b914"
)

Property.create(
  title: "Modern Loft in NYC",
  description: "Enjoy skyline views in this sleek Manhattan loft just steps from Central Park.",
  address: "88 Lexington Ave, New York, NY",
  price_per_night: 250,
  max_guests: 4,
  image: "https://images.unsplash.com/photo-1505693416388-ac5ce068fe85"
)

Property.create(
  title: "Seaside Cottage in Greece",
  description: "Wake up to ocean breezes in this charming white-and-blue seaside escape.",
  address: "45 Ocean Way, Santorini, Greece",
  price_per_night: 180,
  max_guests: 6,
  image: "https://images.unsplash.com/photo-1601758173925-199686baf90f"
)

Property.create(
  title: "Tokyo Micro-Apartment",
  description: "Compact but stylish, this Tokyo stay is perfect for solo travelers or couples.",
  address: "2-16 Shibuya, Tokyo, Japan",
  price_per_night: 75,
  max_guests: 2,
  image: "https://images.unsplash.com/photo-1573164574396-9d4db3b33217"
)

Property.create(
  title: "Rustic Cabin in the Rockies",
  description: "Cozy up in a woodsy retreat with a fireplace, hot tub, and mountain views.",
  address: "320 Bear Paw Trail, Aspen, CO",
  price_per_night: 200,
  max_guests: 5,
  image: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c"
)

Property.create(
  title: "Luxury Desert Dome",
  description: "Sleep under the stars in this one-of-a-kind desert glamping dome.",
  address: "7 Mirage Drive, Joshua Tree, CA",
  price_per_night: 150,
  max_guests: 3,
  image: "https://images.unsplash.com/photo-1558888291-620cbfbe8e0e"
)

Property.create(
  title: "Canal House in Amsterdam",
  description: "Charming canal-side home with bicycles included, perfect for exploring the city.",
  address: "23 Prinsengracht, Amsterdam, Netherlands",
  price_per_night: 130,
  max_guests: 4,
  image: "https://images.unsplash.com/photo-1570129477492-45c003edd2be"
)

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
