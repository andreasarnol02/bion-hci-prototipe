# Class Diagram - Restaurant Discovery Platform

## Overview

This document presents the comprehensive Class Diagram for the Restaurant Discovery Platform, showing all model classes, their attributes, methods, and relationships within the system.

## System Architecture

The Restaurant Discovery Platform follows a Model-View-Controller (MVC) architecture with the following core components:

- **Models**: Data layer representing business entities and their relationships
- **Controllers**: Handle user requests and coordinate between models and views
- **Views**: Present data to users through web interfaces
- **Services**: External integrations (email, geocoding, image storage)

## Class Diagram

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    RESTAURANT DISCOVERY PLATFORM                                │
│                                           CLASS DIAGRAM                                         │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                        CORE MODELS                                              │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│         ApplicationRecord       │
│                                 │
│ + primary_abstract_class        │
└─────────────────────────────────┘
                    ▲
                    │
                    │ inherits
                    │
┌─────────────────────────────────┐
│            User                 │
│                                 │
│ # email: string                 │
│ # encrypted_password: string    │
│ # name: string                  │
│ # phone: string                 │
│ # preferred_language: string    │
│ # confirmed_at: datetime        │
│ # confirmation_token: string    │
│ # reset_password_token: string  │
│ # remember_created_at: datetime │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + devise modules                │
│ + has_many :reservations        │
│ + has_many :reviews             │
│ + has_many :favorites           │
│ + has_many :favorite_restaurants│
│ + validates :name               │
│ + validates :preferred_language │
│ + validates :phone              │
│ + set_default_language()        │
└─────────────────────────────────┘
                    │
                    │ 1
                    │
                    ▼
┌─────────────────────────────────┐
│         AdminUser               │
│                                 │
│ # email: string                 │
│ # encrypted_password: string    │
│ # name: string                  │
│ # role: string                  │
│ # active: boolean               │
│ # confirmed_at: datetime        │
│ # confirmation_token: string    │
│ # reset_password_token: string  │
│ # remember_created_at: datetime │
│ # sign_in_count: integer        │
│ # current_sign_in_at: datetime  │
│ # last_sign_in_at: datetime     │
│ # current_sign_in_ip: string    │
│ # last_sign_in_ip: string       │
│ # locked_at: datetime           │
│ # failed_attempts: integer      │
│ # unlock_token: string          │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + devise modules                │
│ + validates :name               │
│ + validates :role               │
│ + validates :email              │
│ + active_for_authentication?()  │
│ + inactive_message()            │
│ + super_admin?()                │
│ + manager?()                    │
│ + display_name()                │
│ + can_manage_users?()           │
│ + can_manage_restaurants?()     │
│ + can_manage_reservations?()    │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    RESTAURANT MODELS                                            │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│         Restaurant              │
│                                 │
│ # id: integer                   │
│ # name: string                  │
│ # slug: string                  │
│ # description: text             │
│ # address: string               │
│ # latitude: decimal             │
│ # longitude: decimal            │
│ # phone: string                 │
│ # email: string                 │
│ # website: string               │
│ # cuisine_type: string          │
│ # price_range: integer          │
│ # hours_monday: string          │
│ # hours_tuesday: string         │
│ # hours_wednesday: string       │
│ # hours_thursday: string        │
│ # hours_friday: string          │
│ # hours_saturday: string        │
│ # hours_sunday: string          │
│ # capacity: integer             │
│ # rating: decimal               │
│ # requires_down_payment: boolean│
│ # down_payment_amount: decimal  │
│ # down_payment_type: string     │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + friendly_id :name             │
│ + has_many :reservations        │
│ + has_many :reviews             │
│ + has_many :menu_items          │
│ + has_many :favorites           │
│ + has_many :favorited_by_users  │
│ + has_many :restaurant_restaurant_features│
│ + has_many :restaurant_features │
│ + has_many_attached :images     │
│ + geocoded_by :address          │
│ + validates :name               │
│ + validates :description        │
│ + validates :address            │
│ + validates :phone              │
│ + validates :email              │
│ + validates :cuisine_type       │
│ + validates :price_range        │
│ + validates :rating             │
│ + validates :capacity           │
│ + average_rating()              │
│ + total_reviews()               │
│ + price_range_symbol()          │
│ + open_now?()                   │
│ + hours_for_day(day)            │
│ + weekly_hours()                │
│ + feature_names()               │
│ + features_by_category()        │
│ + has_feature?(feature_name)    │
│ + amenity_features()            │
│ + dietary_features()            │
│ + accessibility_features()      │
│ + service_features()            │
│ + down_payment_required?()      │
│ + formatted_down_payment()      │
└─────────────────────────────────┘
                    │
                    │ 1
                    │
                    ▼
┌─────────────────────────────────┐
│        MenuItem                 │
│                                 │
│ # id: integer                   │
│ # restaurant_id: integer        │
│ # name: string                  │
│ # description: text             │
│ # price: decimal                │
│ # category: string              │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :restaurant        │
│ + has_many :menu_item_dietary_options│
│ + has_many :dietary_options     │
│ + has_one_attached :image       │
│ + validates :name               │
│ + validates :description        │
│ + validates :price              │
│ + validates :category           │
│ + dietary_tags()                │
│ + dietary_tags_with_colors()    │
│ + formatted_price()             │
│ + has_dietary_option?(option_name)│
└─────────────────────────────────┘
                    │
                    │ 1
                    │
                    ▼
┌─────────────────────────────────┐
│    MenuItemDietaryOption        │
│                                 │
│ # id: integer                   │
│ # menu_item_id: integer         │
│ # dietary_option_id: integer    │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :menu_item         │
│ + belongs_to :dietary_option    │
│ + validates uniqueness          │
└─────────────────────────────────┘
                    │
                    │ N
                    │
                    ▼
┌─────────────────────────────────┐
│      DietaryOption              │
│                                 │
│ # id: integer                   │
│ # name: string                  │
│ # color: string                 │
│ # active: boolean               │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + has_many :menu_item_dietary_options│
│ + has_many :menu_items          │
│ + validates :name               │
│ + validates :color              │
│ + set_defaults()                │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    FEATURE MODELS                                               │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│     RestaurantFeature           │
│                                 │
│ # id: integer                   │
│ # name: string                  │
│ # category: string              │
│ # color: string                 │
│ # icon: string                  │
│ # active: boolean               │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + has_many :restaurant_restaurant_features│
│ + has_many :restaurants         │
│ + validates :name               │
│ + validates :category           │
│ + validates :color              │
│ + validates :icon               │
│ + set_defaults()                │
└─────────────────────────────────┘
                    │
                    │ 1
                    │
                    ▼
┌─────────────────────────────────┐
│ RestaurantRestaurantFeature     │
│                                 │
│ # id: integer                   │
│ # restaurant_id: integer        │
│ # restaurant_feature_id: integer│
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :restaurant        │
│ + belongs_to :restaurant_feature│
│ + validates uniqueness          │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                   RESERVATION MODELS                                            │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│        Reservation              │
│                                 │
│ # id: integer                   │
│ # user_id: integer              │
│ # restaurant_id: integer        │
│ # reservation_date: date        │
│ # reservation_time: time        │
│ # party_size: integer           │
│ # status: string                │
│ # special_requests: text        │
│ # confirmation_code: string     │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :user              │
│ + belongs_to :restaurant        │
│ + validates :reservation_date   │
│ + validates :reservation_time   │
│ + validates :party_size         │
│ + validates :status             │
│ + datetime()                    │
│ + formatted_datetime()          │
│ + generate_confirmation_code()  │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                     REVIEW MODELS                                               │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│           Review                │
│                                 │
│ # id: integer                   │
│ # user_id: integer              │
│ # restaurant_id: integer        │
│ # rating: integer               │
│ # title: string                 │
│ # content: text                 │
│ # visit_date: date              │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :user              │
│ + belongs_to :restaurant        │
│ + validates :rating             │
│ + validates :title              │
│ + validates :content            │
│ + formatted_visit_date()        │
│ + rating_stars()                │
│ + update_restaurant_rating()    │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    FAVORITE MODELS                                              │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│          Favorite               │
│                                 │
│ # id: integer                   │
│ # user_id: integer              │
│ # restaurant_id: integer        │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :user              │
│ + belongs_to :restaurant        │
│ + validates uniqueness          │
└─────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    PAYMENT MODELS                                               │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────┐
│          Payment                │
│                                 │
│ # id: integer                   │
│ # reservation_id: integer       │
│ # user_id: integer              │
│ # amount: decimal               │
│ # currency: string              │
│ # payment_method: string        │
│ # payment_gateway: string       │
│ # transaction_id: string        │
│ # status: string                │
│ # gateway_response: text         │
│ # paid_at: datetime             │
│ # created_at: datetime          │
│ # updated_at: datetime          │
│                                 │
│ + belongs_to :reservation       │
│ + belongs_to :user              │
│ + validates :amount             │
│ + validates :payment_method     │
│ + validates :status             │
│ + pending?()                    │
│ + completed?()                  │
│ + failed?()                     │
│ + refunded?()                   │
│ + formatted_amount()            │
│ + gateway_name()                │
└─────────────────────────────────┘
```

## Relationships Summary

### One-to-Many Relationships
- **User** → **Reservation** (1:N)
- **User** → **Review** (1:N)
- **User** → **Favorite** (1:N)
- **User** → **Payment** (1:N)
- **Restaurant** → **Reservation** (1:N)
- **Restaurant** → **Review** (1:N)
- **Restaurant** → **MenuItem** (1:N)
- **Restaurant** → **Favorite** (1:N)
- **Restaurant** → **RestaurantRestaurantFeature** (1:N)
- **RestaurantFeature** → **RestaurantRestaurantFeature** (1:N)
- **MenuItem** → **MenuItemDietaryOption** (1:N)
- **DietaryOption** → **MenuItemDietaryOption** (1:N)
- **Reservation** → **Payment** (1:1)

### Many-to-Many Relationships
- **Restaurant** ↔ **RestaurantFeature** (through RestaurantRestaurantFeature)
- **MenuItem** ↔ **DietaryOption** (through MenuItemDietaryOption)
- **User** ↔ **Restaurant** (through Favorite)

### Inheritance Relationships
- **ApplicationRecord** ← **User** (inherits)
- **ApplicationRecord** ← **AdminUser** (inherits)
- **ApplicationRecord** ← **Restaurant** (inherits)
- **ApplicationRecord** ← **MenuItem** (inherits)
- **ApplicationRecord** ← **Reservation** (inherits)
- **ApplicationRecord** ← **Review** (inherits)
- **ApplicationRecord** ← **Favorite** (inherits)
- **ApplicationRecord** ← **RestaurantFeature** (inherits)
- **ApplicationRecord** ← **RestaurantRestaurantFeature** (inherits)
- **ApplicationRecord** ← **DietaryOption** (inherits)
- **ApplicationRecord** ← **MenuItemDietaryOption** (inherits)

## Model Attributes and Validations

### User Model
- **Attributes**: email, encrypted_password, name, phone, preferred_language, confirmation fields
- **Validations**: name presence and length, preferred_language inclusion, phone format
- **Associations**: has_many reservations, reviews, favorites
- **Authentication**: Devise integration with multiple modules

### AdminUser Model
- **Attributes**: email, encrypted_password, name, role, active status, tracking fields
- **Validations**: name presence, role inclusion, email uniqueness
- **Associations**: Inherits from ApplicationRecord
- **Authentication**: Devise integration with admin-specific modules

### Restaurant Model
- **Attributes**: name, slug, description, address, coordinates, contact info, business details
- **Validations**: comprehensive validation for all business-critical fields
- **Associations**: has_many reservations, reviews, menu_items, favorites, features
- **Features**: FriendlyId for SEO, geocoding, image attachments, dynamic feature methods

### MenuItem Model
- **Attributes**: name, description, price, category, restaurant association
- **Validations**: name, price, category presence and format validation
- **Associations**: belongs_to restaurant, has_many dietary_options through join table
- **Features**: image attachment, dietary option management

### Reservation Model
- **Attributes**: user/restaurant associations, date/time, party_size, status, confirmation
- **Validations**: date/time validation, party size limits, status inclusion
- **Associations**: belongs_to user and restaurant
- **Features**: automatic confirmation code generation, datetime formatting

### Review Model
- **Attributes**: user/restaurant associations, rating, title, content, visit_date
- **Validations**: rating range, content length, visit date validation, uniqueness
- **Associations**: belongs_to user and restaurant
- **Features**: automatic restaurant rating updates, formatted display methods

### Feature Models
- **RestaurantFeature**: name, category, color, icon, active status
- **RestaurantRestaurantFeature**: join table for many-to-many relationship
- **DietaryOption**: name, color, active status for menu items
- **MenuItemDietaryOption**: join table for menu item dietary options

## Key Design Patterns

### 1. ActiveRecord Pattern
All models inherit from `ApplicationRecord` which inherits from `ActiveRecord::Base`, providing:
- Object-relational mapping (ORM)
- Database abstraction
- Query interface
- Validation framework

### 2. Association Patterns
- **has_many/belongs_to**: Standard Rails associations for one-to-many relationships
- **has_many :through**: For many-to-many relationships with join tables
- **has_many_attached**: For file attachments using Active Storage

### 3. Validation Patterns
- **Presence validation**: Required fields
- **Format validation**: Email, phone number patterns
- **Inclusion validation**: Enum-like values
- **Custom validation**: Business logic validation (e.g., date constraints)

### 4. Authentication Patterns
- **Devise integration**: Standard Rails authentication gem
- **Role-based access**: AdminUser with different permission levels
- **Confirmation flow**: Email confirmation for user registration

### 5. External Integration Patterns
- **Geocoding**: Automatic coordinate generation from addresses
- **FriendlyId**: SEO-friendly URL slugs
- **Active Storage**: File attachment management
- **Image processing**: Restaurant and menu item images

## Database Schema Considerations

### Primary Keys
- All models use auto-incrementing integer primary keys
- Standard Rails convention with `id` field

### Foreign Keys
- Proper foreign key relationships maintained
- Cascade delete options for dependent records

### Indexes
- Email fields indexed for authentication performance
- Foreign key fields indexed for join performance
- Slug fields indexed for FriendlyId performance

### Data Types
- **Strings**: Names, descriptions, contact information
- **Text**: Longer content fields (descriptions, special requests)
- **Integers**: IDs, ratings, counts, capacity
- **Decimals**: Prices, coordinates, average ratings
- **Booleans**: Active status, confirmation flags
- **Dates/Times**: Timestamps, reservation dates, visit dates

## Security Considerations

### Data Protection
- Password encryption through Devise
- CSRF protection on all forms
- SQL injection prevention through parameterized queries
- XSS protection through Rails sanitization

### Access Control
- Authentication required for user actions
- Role-based permissions for admin users
- User data isolation (users can only access their own data)

### Validation Security
- Input validation on all user-provided data
- File upload restrictions for images
- Email format validation
- Phone number format validation

## Performance Optimizations

### Database Optimization
- Proper indexing on frequently queried fields
- Pagination for large result sets
- Eager loading to prevent N+1 queries

### Caching Strategy
- Fragment caching for restaurant listings
- Page caching for static content
- Asset pipeline optimization

### Query Optimization
- Scopes for common queries
- Counter caches for associated counts
- Database-level constraints and validations

This class diagram provides a comprehensive view of the Restaurant Discovery Platform's data model, ensuring all stakeholders understand the system's structure, relationships, and design patterns.
