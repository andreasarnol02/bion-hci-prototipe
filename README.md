# 🍽️ Restaurant Reservation System

A comprehensive web application built with Ruby on Rails 8 that connects diners with restaurants, enabling seamless discovery, booking, and dining experiences. Features modern design system, multi-language support, and production-ready deployment configuration.

![Ruby on Rails](https://img.shields.io/badge/Ruby%20on%20Rails-8.0-red?logo=rubyonrails)
![Tailwind CSS](https://img.shields.io/badge/Tailwind%20CSS-3.0-blue?logo=tailwindcss)
![ViewComponent](https://img.shields.io/badge/ViewComponent-4.0-green)
![Devise](https://img.shields.io/badge/Devise-Authentication-yellow)

## ✨ Features

### 🔍 **Smart Restaurant Discovery**
- Advanced search with multiple filters (cuisine, price, dietary options)
- Location-based recommendations with geocoding
- Real-time availability and "open now" status
- Comprehensive restaurant profiles with photos, menus, and reviews

### 👤 **User Management**
- Secure authentication with Devise (email confirmation required)
- Multi-language support (English/Indonesian)
- User profiles with preferences and reservation history
- Favorite restaurants and personalized recommendations

### 📅 **Reservation System**
- Real-time booking with instant confirmation
- Flexible date/time selection with availability checking
- Party size management with capacity validation
- Special requests and dietary accommodations
- Reservation modification and cancellation

### ⭐ **Review & Rating System**
- 5-star rating system with detailed reviews
- Photo uploads for authentic experiences
- Verified reviews from confirmed reservations
- Aggregate ratings and review filtering

### 🎨 **Modern Design System**
- Component-based architecture with ViewComponent
- Consistent UI with Tailwind CSS
- Responsive design for all devices
- Accessibility-first approach (WCAG 2.1 AA)

### 🌐 **Production Ready**
- Email delivery with SendGrid integration
- Cloud storage with Cloudflare R2
- Comprehensive test coverage
- CI/CD ready with Kamal 2 deployment

## 🚀 Quick Start

### Prerequisites

- Ruby 3.4.6+
- Rails 8.0+
- Node.js 18+ (for asset compilation)
- SQLite3 (development) / PostgreSQL (production)

### Installation

```bash
# Clone the repository
git clone https://github.com/your-username/restaurant-reservation-system.git
cd restaurant-reservation-system

# Install dependencies
bundle install

# Setup database
rails db:create db:migrate db:seed

# Start the server
rails server
```

Visit `http://localhost:3000` to see the application in action!

### Development Setup

```bash
# Install Tailwind CSS
rails tailwindcss:install

# Generate sample data
rails db:seed

# Run tests
rails test

# Start with live reloading
bin/dev
```

## 📚 Documentation

### For Developers
- **[Developer Guide](docs/DEVELOPER_GUIDE.md)** - Architecture, setup, and development workflow
- **[Design System](docs/DESIGN_SYSTEM.md)** - Component library and usage guidelines
- **[Setup Guide](SETUP_GUIDE.md)** - Production deployment and configuration

### For Product Team
- **[Product Guide](docs/PRODUCT_GUIDE.md)** - Features, user stories, and success metrics
- **[End-to-End Flows](docs/END_TO_END_FLOWS.md)** - Complete user journeys and optimization

## 🏗️ Architecture

### Tech Stack
```
Frontend:  Tailwind CSS + ViewComponent + Stimulus
Backend:   Ruby on Rails 8.0 + Devise
Database:  SQLite (dev) / PostgreSQL (prod)
Storage:   Local (dev) / Cloudflare R2 (prod)
Email:     Letter Opener (dev) / SendGrid (prod)
Testing:   Minitest + Fixtures
Deploy:    Kamal 2
```

### Key Models
- **User** - Authentication and profile management
- **Restaurant** - Restaurant information and features
- **Reservation** - Booking system with confirmations
- **Review** - Rating and feedback system
- **MenuItem** - Restaurant menu management

## 🎨 Design System

### Component Library
```erb
<!-- Buttons -->
<%= ui_button(variant: :primary, size: :lg) { "Book Now" } %>

<!-- Cards -->
<%= ui_card(variant: :elevated) { content } %>

<!-- Alerts -->
<%= ui_alert(variant: :success, title: "Success!") { message } %>

<!-- Restaurant Cards -->
<%= restaurant_card(restaurant, show_favorite: true) %>
```

### Helper Methods
```ruby
# Flash messages automatically styled
flash[:success] = "Reservation confirmed!"

# Component shortcuts
ui_button(variant: :primary) { "Submit" }
ui_badge(variant: :success) { "Open" }
```

## 🌐 Multi-Language Support

The application supports English and Indonesian with automatic locale detection:

```yaml
# Locale priority:
1. URL parameter (?locale=id)
2. Session preference
3. User account preference
4. Browser language header
5. Default (English)
```

Switch languages using the language selector in the navigation or programmatically:

```ruby
# In controllers
redirect_to root_path(locale: :id)

# In views
<%= link_to "Bahasa Indonesia", set_language_path(:id), method: :post %>
```

## 🔧 Configuration

### Environment Variables

Create credentials for production:

```bash
# Edit production credentials
EDITOR="code --wait" rails credentials:edit --environment production
```

Required credentials:
```yaml
sendgrid:
  api_key: your_sendgrid_api_key

cloudflare_r2:
  access_key_id: your_r2_access_key
  secret_access_key: your_r2_secret_key
  bucket: your_bucket_name
  endpoint: https://your_account_id.r2.cloudflarestorage.com
```

### Email Configuration

**Development**: Uses Letter Opener (opens emails in browser)
```ruby
# Emails automatically open in browser
config.action_mailer.delivery_method = :letter_opener
```

**Production**: Uses SendGrid SMTP
```ruby
# Configured in config/environments/production.rb
config.action_mailer.delivery_method = :smtp
```

### File Storage

**Development**: Local file system
```yaml
# config/storage.yml
local:
  service: Disk
  root: <%= Rails.root.join("storage") %>
```

**Production**: Cloudflare R2 (S3-compatible)
```yaml
cloudflare_r2:
  service: S3
  # ... credentials from Rails.application.credentials
```

## 🧪 Testing

### Run Tests
```bash
# All tests
rails test

# Specific test file
rails test test/models/user_test.rb

# With coverage
rails test --coverage
```

### Test Structure
```
test/
├── fixtures/     # Test data
├── models/       # Model tests
├── controllers/  # Controller tests
└── integration/  # Integration tests
```

### Sample Test
```ruby
class UserTest < ActiveSupport::TestCase
  test "should create user with valid attributes" do
    user = User.new(
      name: "John Doe",
      email: "john@example.com",
      password: "password123"
    )
    assert user.valid?
  end
end
```

## 🚀 Deployment

### Production Deployment with Kamal 2

1. **Setup Kamal configuration**:
```bash
# Generate Kamal config
kamal init
```

2. **Configure credentials**:
```bash
# Add production secrets
rails credentials:edit --environment production
```

3. **Deploy**:
```bash
# First deployment
kamal setup

# Subsequent deployments
kamal deploy
```

### Manual Deployment

1. **Prepare server**:
```bash
# Install dependencies
sudo apt update
sudo apt install ruby nodejs postgresql
```

2. **Deploy application**:
```bash
# Clone and setup
git clone <repository>
bundle install --without development test
rails assets:precompile
rails db:migrate RAILS_ENV=production
```

## 📊 Performance

### Optimization Features
- **Database**: Includes and joins to prevent N+1 queries
- **Assets**: Compiled and compressed with Rails asset pipeline
- **Images**: Active Storage with variant processing
- **Caching**: Fragment caching for expensive operations
- **CDN**: Cloudflare R2 for global asset delivery

### Monitoring
```ruby
# Add to Gemfile for production monitoring
gem 'newrelic_rpm'  # Application performance
gem 'bullet'        # N+1 query detection
gem 'rack-mini-profiler'  # Request profiling
```

## 🔒 Security

### Built-in Protections
- **CSRF Protection**: Rails default token-based protection
- **SQL Injection**: ActiveRecord parameter binding
- **XSS Protection**: ERB automatic HTML escaping
- **Mass Assignment**: Strong parameters validation

### Authentication Security
- **Password Strength**: Devise validation (6+ characters)
- **Email Confirmation**: Required for account activation
- **Secure Sessions**: Encrypted session cookies
- **Password Reset**: Secure token-based flow

## 🤝 Contributing

### Development Workflow

1. **Fork and clone** the repository
2. **Create feature branch**: `git checkout -b feature/amazing-feature`
3. **Write tests** for new functionality
4. **Implement feature** using design system components
5. **Add translations** for new text
6. **Test thoroughly** across devices and browsers
7. **Submit pull request** with clear description

### Code Style

- Follow Rails conventions and best practices
- Use ViewComponent for all UI elements
- Write descriptive commit messages
- Add appropriate test coverage
- Update documentation for new features

### Component Development

```ruby
# Create new UI component
class Ui::NewComponent < ApplicationComponent
  def initialize(variant: :default, **options)
    @variant = variant
    @options = options
  end

  private

  def component_classes
    base_classes = ["base-component-styles"]
    variant_classes = VARIANTS[@variant] || VARIANTS[:default]
    merge_classes(base_classes.join(" "), variant_classes)
  end
end
```

## 📈 Roadmap

### Phase 1: Core Features ✅
- Restaurant discovery and filtering
- User authentication with email confirmation
- Reservation system with real-time availability
- Review and rating system
- Multi-language support (EN/ID)

### Phase 2: Enhanced Experience 🔄
- Real-time notifications (SMS/Push)
- Advanced search with location services
- Restaurant owner dashboard
- Loyalty program integration
- Mobile app (PWA)

### Phase 3: Advanced Features 📋
- Payment integration for deposits
- Group booking and event planning
- AI-powered recommendations
- Integration with delivery services
- Multi-city expansion

## 📞 Support

### Getting Help

- **Documentation**: Check the [docs/](docs/) directory
- **Issues**: Create a GitHub issue for bugs
- **Discussions**: Use GitHub Discussions for questions
- **Email**: Contact the development team

### Troubleshooting

**Common Issues**:

1. **Bundle install fails**: Check Ruby version compatibility
2. **Database errors**: Run `rails db:reset` to recreate database
3. **Asset compilation**: Run `rails assets:precompile`
4. **Email not working**: Check mailer configuration in environment files

**Debug Mode**:
```bash
# Enable detailed logging
RAILS_LOG_LEVEL=debug rails server

# Check routes
rails routes | grep restaurant

# Database console
rails dbconsole
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Ruby on Rails** community for the excellent framework
- **Tailwind CSS** for the utility-first CSS framework
- **ViewComponent** for the component architecture
- **Devise** for authentication solution
- **Contributors** who helped build this system

---

**Built with ❤️ for the restaurant and dining community**

For detailed setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)  
For development guidelines, see [docs/DEVELOPER_GUIDE.md](docs/DEVELOPER_GUIDE.md)
