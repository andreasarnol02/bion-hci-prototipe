# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Seeding database..."

# Create default dietary options
puts "Creating dietary options..."
dietary_options = [
  { name: "Halal", description: "Prepared according to Islamic dietary laws", color: "#10B981" },
  { name: "Vegan", description: "Contains no animal products", color: "#059669" },
  { name: "Vegetarian", description: "Contains no meat or fish", color: "#34D399" },
  { name: "Gluten-Free", description: "Contains no gluten", color: "#F59E0B" },
  { name: "Dairy-Free", description: "Contains no dairy products", color: "#3B82F6" },
  { name: "Nut-Free", description: "Contains no nuts", color: "#EF4444" },
  { name: "Keto-Friendly", description: "Low in carbohydrates", color: "#8B5CF6" },
  { name: "Low-Sodium", description: "Reduced sodium content", color: "#06B6D4" },
  { name: "Organic", description: "Made with organic ingredients", color: "#84CC16" },
  { name: "Spicy", description: "Contains spicy ingredients", color: "#DC2626" }
]

created_dietary_options = dietary_options.map do |option|
  DietaryOption.find_or_create_by!(name: option[:name]) do |dietary_option|
    dietary_option.description = option[:description]
    dietary_option.color = option[:color]
    dietary_option.active = true
  end
end

puts "✅ Created #{created_dietary_options.count} dietary options"

# Create restaurant features
puts "Creating restaurant features..."
restaurant_features = [
  # Amenities
  { name: "WiFi", description: "Free wireless internet access", icon: "wifi", color: "#3B82F6", category: "amenity" },
  { name: "Smoking Area", description: "Designated smoking area available", icon: "smoking", color: "#6B7280", category: "amenity" },
  { name: "Parking", description: "Parking spaces available", icon: "parking", color: "#10B981", category: "amenity" },
  { name: "Air Conditioning", description: "Climate controlled environment", icon: "ac", color: "#06B6D4", category: "amenity" },
  { name: "Outdoor Seating", description: "Outdoor dining area", icon: "outdoor", color: "#84CC16", category: "amenity" },

  # Accessibility
  { name: "Wheelchair Accessible", description: "Accessible for wheelchair users", icon: "wheelchair", color: "#8B5CF6", category: "accessibility" },
  { name: "Kid Friendly", description: "Suitable for children and families", icon: "child", color: "#F59E0B", category: "accessibility" },
  { name: "Pet Friendly", description: "Pets are welcome", icon: "pet", color: "#EF4444", category: "accessibility" },

  # Services
  { name: "Delivery", description: "Food delivery service available", icon: "delivery", color: "#10B981", category: "service" },
  { name: "Takeaway", description: "Takeaway orders available", icon: "takeaway", color: "#F59E0B", category: "service" },
  { name: "Reservations", description: "Table reservations accepted", icon: "reservation", color: "#3B82F6", category: "service" },
  { name: "Live Music", description: "Live music performances", icon: "music", color: "#EC4899", category: "service" },
  { name: "Private Dining", description: "Private dining rooms available", icon: "private", color: "#8B5CF6", category: "service" },

  # Dietary/Religious
  { name: "Prayer Room", description: "Prayer room or space available", icon: "prayer", color: "#059669", category: "dietary" },
  { name: "Halal Certified", description: "Halal certified establishment", icon: "halal", color: "#10B981", category: "dietary" },
  { name: "Vegan Menu", description: "Dedicated vegan menu options", icon: "vegan", color: "#059669", category: "dietary" },
  { name: "Vegetarian Options", description: "Vegetarian dishes available", icon: "vegetarian", color: "#34D399", category: "dietary" },
  { name: "Gluten-Free Options", description: "Gluten-free dishes available", icon: "gluten-free", color: "#F59E0B", category: "dietary" }
]

created_restaurant_features = restaurant_features.map do |feature|
  RestaurantFeature.find_or_create_by!(name: feature[:name]) do |restaurant_feature|
    restaurant_feature.description = feature[:description]
    restaurant_feature.icon = feature[:icon]
    restaurant_feature.color = feature[:color]
    restaurant_feature.category = feature[:category]
    restaurant_feature.active = true
  end
end

puts "✅ Created #{created_restaurant_features.count} restaurant features"

# Create users
puts "Creating users..."
users = [
  {
    name: "John Doe",
    email: "john@example.com",
    password: "password123",
    phone: "+6281234567890",
    preferred_language: "en"
  },
  {
    name: "Jane Smith",
    email: "jane@example.com",
    password: "password123",
    phone: "+6281234567891",
    preferred_language: "id"
  },
  {
    name: "Tourist User",
    email: "tourist@example.com",
    password: "password123",
    phone: "+1-555-123-4567",
    preferred_language: "en"
  },
  {
    name: "Family Parent",
    email: "family@example.com",
    password: "password123",
    phone: "+6281234567892",
    preferred_language: "id"
  },
  {
    name: "Admin User",
    email: "admin@example.com",
    password: "password123",
    phone: "+6281234567893",
    preferred_language: "en"
  }
]

created_users = users.map do |user_attrs|
  User.find_or_create_by(email: user_attrs[:email]) do |user|
    user.assign_attributes(user_attrs)
    user.confirmed_at = Time.current # Confirm the user for Devise
  end
end

puts "✅ Created #{created_users.count} users"

# Create restaurants
puts "Creating restaurants..."
restaurants_data = [
  {
    name: "Warung Padang Sederhana",
    description: "Authentic Padang cuisine with traditional recipes passed down through generations. Famous for rendang, gulai, and sambal.",
    address: "Jl. Sudirman No. 123, Jakarta Pusat, DKI Jakarta",
    phone: "+62211234567",
    email: "info@warungpadang.com",
    website: "https://warungpadang.com",
    latitude: -6.2088,
    longitude: 106.8456,
    cuisine_type: "Indonesian",
    price_range: 2,
    rating: 4.5,
    hours_monday: "08:00-22:00",
    hours_tuesday: "08:00-22:00",
    hours_wednesday: "08:00-22:00",
    hours_thursday: "08:00-22:00",
    hours_friday: "08:00-22:00",
    hours_saturday: "08:00-23:00",
    hours_sunday: "08:00-23:00",
    capacity: 50,
    minimum_order: 25000,
    deposit_required: false,
    deposit_amount: 0,
    detailed_hours: "Monday-Friday: 8:00 AM - 10:00 PM, Saturday-Sunday: 8:00 AM - 11:00 PM"
  },
  {
    name: "Sushi Zen",
    description: "Premium Japanese sushi restaurant with fresh ingredients imported daily from Japan. Omakase experience available.",
    address: "Jl. Kemang Raya No. 45, Jakarta Selatan, DKI Jakarta",
    phone: "+62217654321",
    email: "reservations@sushizen.com",
    website: "https://sushizen.com",
    latitude: -6.2615,
    longitude: 106.8106,
    cuisine_type: "Japanese",
    price_range: 4,
    rating: 4.8,
    hours_monday: "17:00-23:00",
    hours_tuesday: "17:00-23:00",
    hours_wednesday: "17:00-23:00",
    hours_thursday: "17:00-23:00",
    hours_friday: "17:00-24:00",
    hours_saturday: "17:00-24:00",
    hours_sunday: "17:00-22:00",
    capacity: 30,
    minimum_order: 150000,
    deposit_required: true,
    deposit_amount: 100000,
    detailed_hours: "Monday-Thursday: 5:00 PM - 11:00 PM, Friday-Saturday: 5:00 PM - 12:00 AM, Sunday: 5:00 PM - 10:00 PM"
  },
  {
    name: "Pizza Corner",
    description: "Family-friendly Italian restaurant serving wood-fired pizzas and homemade pasta. Great for casual dining and celebrations.",
    address: "Jl. Thamrin No. 78, Jakarta Pusat, DKI Jakarta",
    phone: "+62219876543",
    email: "hello@pizzacorner.com",
    website: "https://pizzacorner.com",
    latitude: -6.1944,
    longitude: 106.8229,
    cuisine_type: "Italian",
    price_range: 3,
    rating: 4.2,
    hours_monday: "11:00-22:00",
    hours_tuesday: "11:00-22:00",
    hours_wednesday: "11:00-22:00",
    hours_thursday: "11:00-22:00",
    hours_friday: "11:00-23:00",
    hours_saturday: "11:00-23:00",
    hours_sunday: "11:00-22:00",
    capacity: 80,
    minimum_order: 50000,
    deposit_required: false,
    deposit_amount: 0,
    detailed_hours: "Monday-Thursday: 11:00 AM - 10:00 PM, Friday-Saturday: 11:00 AM - 11:00 PM, Sunday: 11:00 AM - 10:00 PM"
  },
  {
    name: "Vegan Delight",
    description: "Plant-based restaurant offering healthy and delicious vegan options. All ingredients are organic and locally sourced.",
    address: "Jl. Senopati No. 12, Jakarta Selatan, DKI Jakarta",
    phone: "+62218765432",
    email: "info@vegandelight.com",
    website: "https://vegandelight.com",
    latitude: -6.2297,
    longitude: 106.8175,
    cuisine_type: "Vegan",
    price_range: 2,
    rating: 4.3,
    hours_monday: "09:00-21:00",
    hours_tuesday: "09:00-21:00",
    hours_wednesday: "09:00-21:00",
    hours_thursday: "09:00-21:00",
    hours_friday: "09:00-22:00",
    hours_saturday: "09:00-22:00",
    hours_sunday: "09:00-21:00",
    capacity: 40,
    minimum_order: 35000,
    deposit_required: false,
    deposit_amount: 0,
    detailed_hours: "Monday-Thursday: 9:00 AM - 9:00 PM, Friday-Saturday: 9:00 AM - 10:00 PM, Sunday: 9:00 AM - 9:00 PM"
  },
  {
    name: "Bebek Bengil",
    description: "Famous for crispy duck and traditional Indonesian dishes. A must-visit for authentic local flavors.",
    address: "Jl. Hanoman No. 44, Ubud, Bali",
    phone: "+62361975489",
    email: "info@bebekbengil.com",
    website: "https://bebekbengil.com",
    latitude: -8.5069,
    longitude: 115.2625,
    cuisine_type: "Indonesian",
    price_range: 3,
    rating: 4.6,
    hours_monday: "10:00-22:00",
    hours_tuesday: "10:00-22:00",
    hours_wednesday: "10:00-22:00",
    hours_thursday: "10:00-22:00",
    hours_friday: "10:00-23:00",
    hours_saturday: "10:00-23:00",
    hours_sunday: "10:00-22:00",
    capacity: 60,
    minimum_order: 40000,
    deposit_required: false,
    deposit_amount: 0,
    detailed_hours: "Monday-Thursday: 10:00 AM - 10:00 PM, Friday-Saturday: 10:00 AM - 11:00 PM, Sunday: 10:00 AM - 10:00 PM"
  },
  {
    name: "Locavore",
    description: "Modern Indonesian fine dining restaurant showcasing local ingredients with contemporary techniques.",
    address: "Jl. Dewisita No. 10, Ubud, Bali",
    phone: "+62361977733",
    email: "reservations@locavore.co.id",
    website: "https://locavore.co.id",
    latitude: -8.5081,
    longitude: 115.2618,
    cuisine_type: "Modern Indonesian",
    price_range: 4,
    rating: 4.9,
    hours_monday: "Closed",
    hours_tuesday: "18:00-23:00",
    hours_wednesday: "18:00-23:00",
    hours_thursday: "18:00-23:00",
    hours_friday: "18:00-23:00",
    hours_saturday: "18:00-23:00",
    hours_sunday: "18:00-23:00",
    capacity: 25,
    minimum_order: 200000,
    deposit_required: true,
    deposit_amount: 150000,
    detailed_hours: "Tuesday-Sunday: 6:00 PM - 11:00 PM, Closed on Mondays"
  }
]

created_restaurants = restaurants_data.map do |restaurant_attrs|
  Restaurant.find_or_create_by(name: restaurant_attrs[:name]) do |restaurant|
    restaurant.assign_attributes(restaurant_attrs)
  end
end

puts "✅ Created #{created_restaurants.count} restaurants"

# Associate restaurants with features
puts "Associating restaurants with features..."
restaurant_feature_associations = [
  # Warung Padang Sederhana
  { restaurant: created_restaurants[0], features: [ "WiFi", "Kid Friendly", "Wheelchair Accessible", "Prayer Room", "Halal Certified", "Vegetarian Options", "Takeaway" ] },

  # Sushi Zen
  { restaurant: created_restaurants[1], features: [ "WiFi", "Wheelchair Accessible", "Vegan Menu", "Vegetarian Options", "Gluten-Free Options", "Reservations", "Private Dining" ] },

  # Pizza Corner
  { restaurant: created_restaurants[2], features: [ "WiFi", "Smoking Area", "Kid Friendly", "Wheelchair Accessible", "Vegan Menu", "Vegetarian Options", "Gluten-Free Options", "Delivery", "Takeaway" ] },

  # Vegan Delight
  { restaurant: created_restaurants[3], features: [ "WiFi", "Kid Friendly", "Wheelchair Accessible", "Halal Certified", "Vegan Menu", "Vegetarian Options", "Gluten-Free Options", "Delivery", "Takeaway" ] },

  # Bebek Bengil
  { restaurant: created_restaurants[4], features: [ "WiFi", "Smoking Area", "Kid Friendly", "Prayer Room", "Halal Certified", "Vegetarian Options", "Takeaway", "Outdoor Seating" ] },

  # Locavore
  { restaurant: created_restaurants[5], features: [ "WiFi", "Wheelchair Accessible", "Vegan Menu", "Vegetarian Options", "Gluten-Free Options", "Reservations", "Private Dining", "Live Music" ] }
]

restaurant_feature_associations.each do |association|
  restaurant = association[:restaurant]
  association[:features].each do |feature_name|
    feature = RestaurantFeature.find_by(name: feature_name)
    if feature
      RestaurantRestaurantFeature.find_or_create_by(
        restaurant: restaurant,
        restaurant_feature: feature
      )
    end
  end
end

puts "✅ Associated restaurants with features"

# Create menu items
puts "Creating menu items..."
menu_items_data = [
  # Warung Padang Menu
  { restaurant: created_restaurants[0], name: "Rendang Daging", description: "Slow-cooked beef in rich coconut curry", price: 35000, category: "Main Course", dietary_options: [ "Halal", "Gluten-Free", "Dairy-Free", "Spicy" ] },
  { restaurant: created_restaurants[0], name: "Gulai Ayam", description: "Traditional chicken curry with coconut milk", price: 28000, category: "Main Course", dietary_options: [ "Halal", "Gluten-Free", "Dairy-Free" ] },
  { restaurant: created_restaurants[0], name: "Sayur Lodeh", description: "Mixed vegetables in coconut milk curry", price: 18000, category: "Vegetables", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free" ] },
  { restaurant: created_restaurants[0], name: "Sambal Balado", description: "Spicy chili sauce with tomatoes", price: 8000, category: "Condiments", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free", "Nut-Free", "Spicy" ] },

  # Sushi Zen Menu
  { restaurant: created_restaurants[1], name: "Chef's Omakase", description: "Premium selection of seasonal sushi", price: 280000, category: "Set Menu", dietary_options: [ "Dairy-Free", "Nut-Free" ] },
  { restaurant: created_restaurants[1], name: "Salmon Sashimi", description: "Fresh Norwegian salmon, 6 pieces", price: 85000, category: "Sashimi", dietary_options: [ "Gluten-Free", "Dairy-Free", "Nut-Free" ] },
  { restaurant: created_restaurants[1], name: "Vegetarian Roll", description: "Cucumber, avocado, and pickled radish", price: 45000, category: "Sushi Roll", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Dairy-Free" ] },
  { restaurant: created_restaurants[1], name: "Miso Soup", description: "Traditional soybean paste soup", price: 25000, category: "Soup", dietary_options: [ "Vegan", "Vegetarian", "Dairy-Free" ] },

  # Pizza Corner Menu
  { restaurant: created_restaurants[2], name: "Pizza Margherita", description: "Classic pizza with tomato, mozzarella, basil", price: 65000, category: "Pizza", dietary_options: [ "Vegetarian", "Nut-Free" ] },
  { restaurant: created_restaurants[2], name: "Spaghetti Carbonara", description: "Creamy pasta with bacon and eggs", price: 58000, category: "Pasta", dietary_options: [ "Nut-Free" ] },
  { restaurant: created_restaurants[2], name: "Vegan Supreme", description: "Plant-based cheese with vegetables", price: 72000, category: "Pizza", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Dairy-Free", "Nut-Free" ] },
  { restaurant: created_restaurants[2], name: "Caesar Salad", description: "Fresh romaine with parmesan and croutons", price: 42000, category: "Salad", dietary_options: [ "Vegetarian" ] },

  # Vegan Delight Menu
  { restaurant: created_restaurants[3], name: "Jackfruit Rendang", description: "Plant-based rendang with young jackfruit", price: 42000, category: "Main Course", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free", "Spicy" ] },
  { restaurant: created_restaurants[3], name: "Rainbow Quinoa Bowl", description: "Nutritious bowl with quinoa and vegetables", price: 38000, category: "Healthy Bowl", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free", "Organic" ] },
  { restaurant: created_restaurants[3], name: "Green Power Smoothie", description: "Spinach, banana, mango, coconut milk", price: 25000, category: "Beverages", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free", "Nut-Free", "Organic" ] },
  { restaurant: created_restaurants[3], name: "Vegan Burger", description: "Plant-based patty with fresh vegetables", price: 48000, category: "Main Course", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Dairy-Free" ] },

  # Bebek Bengil Menu
  { restaurant: created_restaurants[4], name: "Crispy Duck", description: "Traditional crispy duck with sambal", price: 85000, category: "Main Course", dietary_options: [ "Halal", "Gluten-Free", "Dairy-Free", "Spicy" ] },
  { restaurant: created_restaurants[4], name: "Gado-Gado", description: "Mixed vegetables with peanut sauce", price: 35000, category: "Salad", dietary_options: [ "Halal", "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free" ] },
  { restaurant: created_restaurants[4], name: "Nasi Gudeg", description: "Sweet jackfruit curry with rice", price: 32000, category: "Main Course", dietary_options: [ "Halal", "Vegetarian", "Gluten-Free", "Dairy-Free" ] },

  # Locavore Menu
  { restaurant: created_restaurants[5], name: "Tasting Menu", description: "7-course modern Indonesian tasting menu", price: 450000, category: "Set Menu", dietary_options: [ "Gluten-Free", "Dairy-Free", "Organic" ] },
  { restaurant: created_restaurants[5], name: "Beef Rendang Reimagined", description: "Modern take on classic rendang", price: 180000, category: "Main Course", dietary_options: [ "Gluten-Free", "Dairy-Free", "Spicy" ] },
  { restaurant: created_restaurants[5], name: "Vegetarian Tasting", description: "Plant-based 5-course menu", price: 350000, category: "Set Menu", dietary_options: [ "Vegan", "Vegetarian", "Gluten-Free", "Dairy-Free", "Organic" ] }
]

created_menu_items = []
menu_items_data.each do |item_attrs|
  menu_item = MenuItem.find_or_create_by(
    restaurant: item_attrs[:restaurant],
    name: item_attrs[:name]
  ) do |item|
    item.assign_attributes(item_attrs.except(:restaurant, :dietary_options))
  end
  created_menu_items << { menu_item: menu_item, dietary_options: item_attrs[:dietary_options] }
end

puts "✅ Created menu items for all restaurants"

# Associate menu items with dietary options
puts "Associating menu items with dietary options..."
created_menu_items.each do |item_data|
  menu_item = item_data[:menu_item]
  dietary_option_names = item_data[:dietary_options] || []

  dietary_option_names.each do |option_name|
    dietary_option = DietaryOption.find_by(name: option_name)
    if dietary_option
      MenuItemDietaryOption.find_or_create_by(
        menu_item: menu_item,
        dietary_option: dietary_option
      )
    end
  end
end

puts "✅ Associated menu items with dietary options"

# Create some sample reservations
puts "Creating sample reservations..."
reservations_data = [
  { user: created_users[0], restaurant: created_restaurants[0], reservation_date: Date.tomorrow, reservation_time: Time.parse("19:00"), party_size: 4, status: "confirmed", special_requests: "Anniversary dinner, window table please" },
  { user: created_users[1], restaurant: created_restaurants[1], reservation_date: Date.current + 2.days, reservation_time: Time.parse("20:00"), party_size: 2, status: "pending", special_requests: "Omakase for two, shellfish allergy" },
  { user: created_users[2], restaurant: created_restaurants[2], reservation_date: Date.current + 3.days, reservation_time: Time.parse("12:30"), party_size: 6, status: "confirmed", special_requests: "Family with children, need high chairs" },
  { user: created_users[3], restaurant: created_restaurants[3], reservation_date: Date.current + 1.day, reservation_time: Time.parse("18:00"), party_size: 3, status: "pending", special_requests: "Child-friendly vegan options" }
]

reservations_data.each do |reservation_attrs|
  reservation = Reservation.find_or_create_by(
    user: reservation_attrs[:user],
    restaurant: reservation_attrs[:restaurant],
    reservation_date: reservation_attrs[:reservation_date],
    reservation_time: reservation_attrs[:reservation_time]
  ) do |r|
    r.assign_attributes(reservation_attrs.except(:user, :restaurant))
  end
end

puts "✅ Created sample reservations"

# Create reviews
puts "Creating reviews..."
reviews_data = [
  { user: created_users[0], restaurant: created_restaurants[0], rating: 5, title: "Authentic and Delicious!", content: "The rendang here is absolutely amazing! Authentic taste that reminds me of my grandmother's cooking.", visit_date: Date.current - 1.week },
  { user: created_users[1], restaurant: created_restaurants[1], rating: 4, title: "Great sushi, but pricey", content: "The quality of sushi here is exceptional. Fresh fish, perfect rice, and beautiful presentation.", visit_date: Date.current - 2.weeks },
  { user: created_users[2], restaurant: created_restaurants[2], rating: 4, title: "Family-friendly with great pizza", content: "Perfect place for families! The kids loved the margherita pizza and the staff was very accommodating.", visit_date: Date.current - 3.days },
  { user: created_users[3], restaurant: created_restaurants[3], rating: 5, title: "Surprisingly delicious vegan food", content: "I was skeptical about vegan food, but this place changed my mind! The jackfruit rendang was incredible.", visit_date: Date.current - 1.month },
  { user: created_users[0], restaurant: created_restaurants[4], rating: 5, title: "Best crispy duck in Bali", content: "The duck is perfectly crispy and the sambal is just the right level of spicy. A must-try!", visit_date: Date.current - 2.months },
  { user: created_users[1], restaurant: created_restaurants[5], rating: 5, title: "Exceptional fine dining experience", content: "Locavore exceeded all expectations. Every dish was a work of art and the flavors were incredible.", visit_date: Date.current - 1.month }
]

reviews_data.each do |review_attrs|
  Review.find_or_create_by(
    user: review_attrs[:user],
    restaurant: review_attrs[:restaurant]
  ) do |review|
    review.assign_attributes(review_attrs.except(:user, :restaurant))
  end
end

puts "✅ Created reviews"

# Create favorites
puts "Creating favorites..."
favorites_data = [
  { user: created_users[0], restaurant: created_restaurants[0] },
  { user: created_users[0], restaurant: created_restaurants[1] },
  { user: created_users[1], restaurant: created_restaurants[3] },
  { user: created_users[2], restaurant: created_restaurants[2] },
  { user: created_users[3], restaurant: created_restaurants[3] },
  { user: created_users[0], restaurant: created_restaurants[4] }
]

favorites_data.each do |favorite_attrs|
  Favorite.find_or_create_by(favorite_attrs)
end

puts "✅ Created favorites"

puts "🎉 Database seeding completed successfully!"
puts "📊 Summary:"
puts "   - Users: #{User.count}"
puts "   - Restaurants: #{Restaurant.count}"
puts "   - Restaurant Features: #{RestaurantFeature.count}"
puts "   - Dietary Options: #{DietaryOption.count}"
puts "   - Menu Items: #{MenuItem.count}"
puts "   - Reservations: #{Reservation.count}"
puts "   - Reviews: #{Review.count}"
puts "   - Favorites: #{Favorite.count}"
