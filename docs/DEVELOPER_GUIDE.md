# Developer Guide - Restaurant Reservation System

## 🏗️ Architecture Overview

This is a Ruby on Rails 8 application built with modern best practices, featuring a component-based design system, comprehensive authentication, and production-ready deployment configuration.

### Tech Stack
- **Backend**: Ruby on Rails 8.0
- **Database**: SQLite (development and production)
- **Authentication**: Devise with email confirmation
- **Styling**: Tailwind CSS
- **Components**: ViewComponent
- **Email**: Letter Opener (dev), Brevo (prod)
- **Storage**: Local (dev), Cloudflare R2 (prod)
- **Payments**: Mock gateway (dev), Indonesian gateways (prod)
- **Testing**: Minitest with fixtures
- **Deployment**: Kamal 2

## 📁 Project Structure

```
app/
├── components/           # ViewComponent design system
│   ├── ui/              # Base UI components
│   │   ├── button_component.rb
│   │   ├── input_component.rb
│   │   ├── card_component.rb
│   │   ├── badge_component.rb
│   │   └── alert_component.rb
│   ├── restaurant_card_component.rb
│   └── application_component.rb
├── controllers/         # MVC controllers
├── models/             # ActiveRecord models
├── views/              # ERB templates
├── helpers/            # View helpers
└── ...

config/
├── environments/       # Environment-specific configs
├── locales/           # I18n translations
├── storage.yml        # Active Storage configuration
└── routes.rb          # Application routes

docs/                  # Documentation
test/                  # Test suite
```

## 🎨 Design System

### Component Architecture

The application uses ViewComponent for a maintainable, reusable component system:

```ruby
# Base component class
class ApplicationComponent < ViewComponent::Base
  private
  
  def merge_classes(*class_lists)
    class_lists.compact.join(" ").strip
  end
  
  def variant_classes(base_classes, variant, variants_map)
    variant_class = variants_map[variant] || variants_map[:default] || ""
    merge_classes(base_classes, variant_class)
  end
end
```

### Available Components

#### Button Component
```ruby
# Usage in views
<%= ui_button(variant: :primary, size: :lg) do %>
  Click Me
<% end %>

# Available variants: :primary, :secondary, :success, :danger, :warning, :ghost, :link
# Available sizes: :xs, :sm, :md, :lg, :xl
```

#### Input Component
```ruby
<%= ui_input(
  label: "Email Address",
  type: :email,
  placeholder: "Enter your email",
  required: true,
  error: "Email is required"
) %>
```

#### Card Component
```ruby
<%= ui_card(variant: :elevated, padding: :lg) do %>
  Card content here
<% end %>
```

#### Badge Component
```ruby
<%= ui_badge(variant: :success, size: :sm) do %>
  Open Now
<% end %>
```

#### Alert Component
```ruby
<%= ui_alert(variant: :success, title: "Success!", dismissible: true) do %>
  Your reservation has been confirmed.
<% end %>
```

### Helper Methods

The `ComponentsHelper` provides shortcuts for common component usage:

```ruby
# In views
ui_button(variant: :primary) { "Submit" }
ui_card(padding: :lg) { content }
ui_badge(variant: :success) { "Active" }
ui_alert(variant: :danger) { "Error message" }

# Flash messages automatically use design system
flash[:success] = "Operation completed!"
# Renders as ui_alert with success variant
```

## 🗄️ Database Schema

### Core Models

#### User (Devise)
```ruby
# Authentication fields (managed by Devise)
email, encrypted_password, confirmation_token, confirmed_at

# Custom fields
name, phone, preferred_language

# Associations
has_many :reservations, :reviews, :favorites
```

#### Restaurant
```ruby
# Basic info
name, description, address, phone, email, cuisine_type

# Business details
price_range, rating, capacity, minimum_order, deposit_required, deposit_amount

# Hours (individual columns for each day)
hours_monday, hours_tuesday, ..., hours_sunday

# Features (boolean flags)
wifi, parking, air_conditioning, wheelchair_accessible, kid_friendly, prayer_room

# Dietary options (boolean flags)
halal, vegan_options, vegetarian_options, gluten_free, dairy_free, nut_free

# Geocoding
latitude, longitude

# Associations
has_many :reservations, :reviews, :menu_items, :favorites
has_many_attached :images
```

#### Reservation
```ruby
# Core fields
reservation_date, reservation_time, party_size, status, special_requests, confirmation_code

# Associations
belongs_to :user, :restaurant

# Status values: 'pending', 'confirmed', 'cancelled', 'completed'
```

#### Review
```ruby
# Review data
rating (1-5), title, content, visit_date

# Associations
belongs_to :user, :restaurant
```

#### MenuItem
```ruby
# Menu item details
name, description, price, category

# Dietary flags
vegetarian, vegan, gluten_free, spicy

# Associations
belongs_to :restaurant
has_one_attached :image
```

### Key Relationships

```ruby
User
├── has_many :reservations
├── has_many :reviews
├── has_many :favorites
└── has_many :favorite_restaurants (through favorites)

Restaurant
├── has_many :reservations
├── has_many :reviews
├── has_many :menu_items
├── has_many :favorites
├── has_many :favorited_by_users (through favorites)
└── has_many_attached :images

Reservation
├── belongs_to :user
└── belongs_to :restaurant
```

## 🔐 Authentication & Authorization

### Devise Configuration

The application uses Devise with the following modules:
- `:database_authenticatable` - Login with email/password
- `:registerable` - User registration
- `:recoverable` - Password reset
- `:rememberable` - Remember me functionality
- `:validatable` - Email/password validation
- `:confirmable` - Email confirmation required

### User Registration Flow

1. User fills registration form with name, email, phone, preferred language
2. Devise creates user with `confirmed_at: nil`
3. Confirmation email sent via configured mailer
4. User clicks confirmation link
5. Account activated, user can sign in

### Authorization Patterns

```ruby
# Controller-level authentication
before_action :authenticate_user!

# Resource ownership checks
def require_correct_user
  redirect_to root_path unless @resource.user == current_user
end

# View-level conditionals
<% if user_signed_in? %>
  <!-- Authenticated content -->
<% else %>
  <!-- Guest content -->
<% end %>
```

## 🌐 Internationalization (I18n)

### Configuration

```ruby
# config/application.rb
config.i18n.available_locales = [:en, :id]
config.i18n.default_locale = :en
```

### Locale Detection Priority

1. URL parameter (`params[:locale]`)
2. Session preference (`session[:locale]`)
3. User preference (`current_user.preferred_language`)
4. Browser language header
5. Default locale (`:en`)

### Translation Files

```yaml
# config/locales/en.yml
en:
  navigation:
    home: "Home"
    restaurants: "Restaurants"
    reservations: "Reservations"
  
  restaurants:
    open_now: "Open Now"
    closed_now: "Closed"
    make_reservation: "Make Reservation"
```

### Usage in Views

```erb
<%= t('restaurants.open_now') %>
<%= t('restaurants.capacity', capacity: @restaurant.capacity) %>
<%= t('restaurants.no_results', default: 'No restaurants found') %>
```

## 🔍 Search & Filtering

### Search Implementation

The application uses Ransack for flexible search:

```ruby
# Controller
@q = Restaurant.ransack(params[:q])
@restaurants = @q.result.includes(:reviews, images_attachments: :blob)

# Apply custom scopes
@restaurants = apply_filters(@restaurants)
```

### Available Filters

#### Basic Filters
- Text search (name, description)
- Cuisine type
- Price range (1-4 scale)
- Minimum rating
- Capacity requirements

#### Facility Filters
- WiFi, Parking, AC
- Wheelchair accessible
- Kid-friendly
- Prayer room

#### Dietary Filters
- Halal certified
- Vegan options
- Vegetarian options
- Gluten-free options
- Dairy-free, Nut-free

#### Location-based
- Geocoded search with radius
- "Open now" status

### Custom Scopes

```ruby
# app/models/restaurant.rb
scope :by_cuisine, ->(cuisine) { where(cuisine_type: cuisine) if cuisine.present? }
scope :by_price_range, ->(range) { where(price_range: range) if range.present? }
scope :halal, -> { where(halal: true) }
scope :with_wifi, -> { where(wifi: true) }
scope :with_capacity, ->(min) { where('capacity >= ?', min) if min.present? }
```

## 📧 Email Configuration

### Development Setup (Letter Opener)

```ruby
# config/environments/development.rb
config.action_mailer.delivery_method = :letter_opener
config.action_mailer.perform_deliveries = true
config.action_mailer.default_url_options = { host: "localhost", port: 3000 }
```

Emails open automatically in browser during development.

### Production Setup (Brevo)

```ruby
# config/environments/production.rb
config.action_mailer.delivery_method = :smtp
config.action_mailer.smtp_settings = {
  user_name: 'apikey',
  password: Rails.application.credentials.dig(:brevo, :api_key),
  domain: 'hci.andreasarnol.com',
  address: 'smtp-relay.brevo.com',
  port: 587,
  authentication: :plain,
  enable_starttls_auto: true
}
```

### Required Credentials

```yaml
# rails credentials:edit --environment production
brevo:
  api_key: your_brevo_api_key_here
```

## 💳 Payment Gateway Configuration

### Development (Mock Gateway)

```ruby
# config/environments/development.rb
config.payment_gateway = {
  provider: 'mock',
  enabled: true,
  test_mode: true
}
```

### Production (Indonesian Gateways)

```ruby
# config/environments/production.rb
config.payment_gateway = {
  provider: 'midtrans', # or 'dana', 'ovo', 'gopay'
  enabled: true,
  test_mode: false,
  server_key: Rails.application.credentials.dig(:midtrans, :server_key),
  client_key: Rails.application.credentials.dig(:midtrans, :client_key)
}
```

### Required Credentials

```yaml
# rails credentials:edit --environment production
midtrans:
  server_key: your_midtrans_server_key_here
  client_key: your_midtrans_client_key_here

# Alternative gateways
dana:
  api_key: your_dana_api_key_here
  merchant_id: your_dana_merchant_id_here

ovo:
  app_id: your_ovo_app_id_here
  secret_key: your_ovo_secret_key_here

gopay:
  client_id: your_gopay_client_id_here
  client_secret: your_gopay_client_secret_here
```

## ☁️ File Storage

### Development (Local)

```yaml
# config/storage.yml
local:
  service: Disk
  root: <%= Rails.root.join("storage") %>
```

### Production (Cloudflare R2)

```yaml
# config/storage.yml
cloudflare_r2:
  service: S3
  access_key_id: <%= Rails.application.credentials.dig(:cloudflare_r2, :access_key_id) %>
  secret_access_key: <%= Rails.application.credentials.dig(:cloudflare_r2, :secret_access_key) %>
  region: auto
  bucket: <%= Rails.application.credentials.dig(:cloudflare_r2, :bucket) %>
  endpoint: <%= Rails.application.credentials.dig(:cloudflare_r2, :endpoint) %>
  force_path_style: true
```

### Required Credentials

```yaml
# rails credentials:edit --environment production
cloudflare_r2:
  access_key_id: your_r2_access_key
  secret_access_key: your_r2_secret_key
  bucket: your_bucket_name
  endpoint: https://your_account_id.r2.cloudflarestorage.com
```

## 🧪 Testing

### Test Structure

```
test/
├── fixtures/          # Test data
├── models/           # Model tests
├── controllers/      # Controller tests
├── integration/      # Integration tests
└── system/          # System tests (if added)
```

### Running Tests

```bash
# All tests
rails test

# Specific test file
rails test test/models/user_test.rb

# Specific test method
rails test test/models/user_test.rb::test_should_be_valid
```

### Fixtures

Test data is defined in `test/fixtures/`:

```yaml
# test/fixtures/users.yml
john:
  name: John Doe
  email: john@example.com
  encrypted_password: <%= Devise::Encryptor.digest(User, 'password123') %>
  confirmed_at: <%= Time.current %>
```

### Test Patterns

```ruby
class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
  end

  test "should be valid" do
    assert @user.valid?
  end

  test "name should be present" do
    @user.name = "   "
    assert_not @user.valid?
  end
end
```

## 🚀 Development Workflow

### Setup

```bash
# Clone repository
git clone <repository_url>
cd restaurant-reservation-system

# Install dependencies
bundle install

# Setup database
rails db:create db:migrate db:seed

# Start server
rails server
```

### Adding New Features

1. **Create branch**: `git checkout -b feature/new-feature`
2. **Write tests**: Add tests for new functionality
3. **Implement feature**: Write code to make tests pass
4. **Update components**: Use design system components
5. **Add translations**: Update locale files
6. **Test manually**: Verify in browser
7. **Create PR**: Submit for review

### Code Style

- Follow Rails conventions
- Use ViewComponent for UI elements
- Write descriptive commit messages
- Add appropriate tests
- Update documentation

### Performance Considerations

- Use `includes()` for N+1 query prevention
- Implement pagination with Kaminari
- Optimize images with Active Storage variants
- Use caching for expensive operations
- Monitor query performance

## 🔧 Configuration Management

### Environment Variables

Development uses `.env` files (if added), production uses Rails credentials.

### Credentials Management

```bash
# Edit development credentials
EDITOR="code --wait" rails credentials:edit

# Edit production credentials
EDITOR="code --wait" rails credentials:edit --environment production
```

### Required Production Credentials

```yaml
brevo:
  api_key: your_brevo_api_key_here

cloudflare_r2:
  access_key_id: xxx
  secret_access_key: xxx
  bucket: your-bucket
  endpoint: https://xxx.r2.cloudflarestorage.com

secret_key_base: xxx (auto-generated)
```

## 📊 Monitoring & Debugging

### Development Tools

- **Rails Console**: `rails console`
- **Database Console**: `rails dbconsole`
- **Routes**: `rails routes`
- **Letter Opener**: Automatic email preview

### Logging

```ruby
# In controllers/models
Rails.logger.info "User #{current_user.id} made reservation"
Rails.logger.error "Failed to process payment: #{error.message}"

# In views (development only)
<%= debug @variable %>
```

### Performance Monitoring

Consider adding:
- **Bullet** gem for N+1 query detection
- **Rack Mini Profiler** for request profiling
- **New Relic** or **Skylight** for production monitoring

## 🔒 Security Considerations

### Built-in Protections

- CSRF protection (Rails default)
- SQL injection prevention (ActiveRecord)
- XSS protection (ERB escaping)
- Mass assignment protection (strong parameters)

### Authentication Security

- Password strength validation (Devise)
- Email confirmation required
- Secure password reset flow
- Remember me token security

### Additional Recommendations

- Use HTTPS in production
- Implement rate limiting
- Regular security updates
- Input validation and sanitization
- Secure file upload handling

This guide provides the foundation for understanding and extending the Restaurant Reservation System. For specific implementation details, refer to the code and additional documentation files.
