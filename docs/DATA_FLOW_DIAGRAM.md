# Data Flow Diagram (DFD) - Restaurant Discovery Platform

## Overview

This document presents the Data Flow Diagram (DFD) for the Restaurant Discovery Platform, showing how data flows through the system from external entities to internal processes and data stores.

## DFD Levels

### Level 0 - Context Diagram

```
┌─────────────────┐    User Registration/Login     ┌─────────────────────────────────┐
│                 │ ──────────────────────────────> │                                 │
│                 │                                 │                                 │
│     Users       │    Search & Browse Restaurants │    Restaurant Discovery         │
│   (Customers)   │ ──────────────────────────────> │        Platform                 │
│                 │                                 │                                 │
│                 │ <────────── Restaurant Info ─── │                                 │
│                 │ <────── Reservation Confirm ─── │                                 │
└─────────────────┘                                 └─────────────────────────────────┘
                                                                     │
                                                                     │ Restaurant Data
                                                                     │ Menu Updates
                                                                     │ Availability
                                                                     ▼
┌─────────────────┐                                 ┌─────────────────────────────────┐
│                 │ ────── Restaurant Info ──────> │                                 │
│   Restaurant    │                                 │          Admin Panel            │
│   Owners/Staff  │ <───── Reservation Data ─────── │                                 │
│                 │                                 │                                 │
└─────────────────┘                                 └─────────────────────────────────┘
```

### Level 1 - System Overview

```
┌─────────────┐
│    Users    │
└─────────────┘
       │
       │ Authentication Request
       ▼
┌─────────────────────────────────────────────────────────────────────────────────┐
│                              RESTAURANT DISCOVERY PLATFORM                       │
│                                                                                 │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │     1.0     │    │     2.0     │    │     3.0     │    │     4.0     │     │
│  │ User Mgmt   │    │ Restaurant  │    │ Reservation │    │   Review    │     │
│  │   System    │    │   Search    │    │   System    │    │   System    │     │
│  └─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘     │
│         │                   │                   │                   │          │
│         ▼                   ▼                   ▼                   ▼          │
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐     │
│  │    D1:      │    │    D2:      │    │    D3:      │    │    D4:      │     │
│  │   Users     │    │ Restaurants │    │Reservations │    │   Reviews   │     │
│  └─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘     │
│                                                                                 │
└─────────────────────────────────────────────────────────────────────────────────┘
       │
       │ Email Notifications
       ▼
┌─────────────┐
│ Email System│
│ (Brevo)     │
└─────────────┘
```

### Level 2 - Detailed Process Flows

#### 2.1 User Management System (Process 1.0)

```
┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Registration Data
       ▼
┌─────────────┐    User Data    ┌─────────────┐
│    1.1      │ ─────────────> │    D1:      │
│  Register   │                │   Users     │
│    User     │ <───────────── │             │
└─────────────┘   User Info    └─────────────┘
       │
       │ Confirmation Email
       ▼
┌─────────────┐
│ Email       │
│ Service     │
└─────────────┘

┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Login Credentials
       ▼
┌─────────────┐    Verify      ┌─────────────┐
│    1.2      │ ─────────────> │    D1:      │
│ Authenticate│                │   Users     │
│    User     │ <───────────── │             │
└─────────────┘   User Data    └─────────────┘
       │
       │ Session Token
       ▼
┌─────────────┐
│    User     │
└─────────────┘
```

#### 2.2 Restaurant Search System (Process 2.0)

```
┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Search Criteria
       ▼
┌─────────────┐    Query       ┌─────────────┐
│    2.1      │ ─────────────> │    D2:      │
│   Search    │                │ Restaurants │
│ Restaurants │ <───────────── │             │
└─────────────┘  Results       └─────────────┘
       │
       │ Restaurant List
       ▼
┌─────────────┐
│    User     │
└─────────────┘

┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Filter Options
       ▼
┌─────────────┐    Filter      ┌─────────────┐
│    2.2      │ ─────────────> │    D2:      │
│   Filter    │                │ Restaurants │
│ Restaurants │ <───────────── │             │
└─────────────┘  Filtered Data └─────────────┘
       │
       │ Filtered Results
       ▼
┌─────────────┐
│    User     │
└─────────────┘
```

#### 2.3 Reservation System (Process 3.0)

```
┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Reservation Request
       ▼
┌─────────────┐    Check       ┌─────────────┐
│    3.1      │ ─────────────> │    D2:      │
│   Check     │                │ Restaurants │
│ Availability│ <───────────── │             │
└─────────────┘  Availability  └─────────────┘
       │
       │ Available Slots
       ▼
┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Booking Details
       ▼
┌─────────────┐    Store       ┌─────────────┐
│    3.2      │ ─────────────> │    D3:      │
│   Create    │                │Reservations │
│ Reservation │ <───────────── │             │
└─────────────┘  Confirmation  └─────────────┘
       │
       │ Confirmation
       ▼
┌─────────────┐
│    User     │
└─────────────┘
```

#### 2.4 Review System (Process 4.0)

```
┌─────────────┐
│    User     │
└─────────────┘
       │
       │ Review Data
       ▼
┌─────────────┐    Validate    ┌─────────────┐
│    4.1      │ ─────────────> │    D1:      │
│  Validate   │                │   Users     │
│   Review    │ <───────────── │             │
└─────────────┘  User Status   └─────────────┘
       │
       │ Valid Review
       ▼
┌─────────────┐    Store       ┌─────────────┐
│    4.2      │ ─────────────> │    D4:      │
│   Store     │                │   Reviews   │
│   Review    │                │             │
└─────────────┘                └─────────────┘
       │
       │ Update Stats
       ▼
┌─────────────┐    Update      ┌─────────────┐
│    4.3      │ ─────────────> │    D2:      │
│   Update    │                │ Restaurants │
│  Restaurant │                │             │
│   Rating    │                └─────────────┘
└─────────────┘
```

## Data Stores

### D1: Users
- **Description**: Stores user account information
- **Data Elements**:
  - User ID (Primary Key)
  - Name
  - Email (Unique)
  - Encrypted Password
  - Phone Number
  - Preferred Language
  - Email Confirmation Status
  - Created/Updated Timestamps

### D2: Restaurants
- **Description**: Stores restaurant information and metadata
- **Data Elements**:
  - Restaurant ID (Primary Key)
  - Name
  - Description
  - Address
  - Latitude/Longitude
  - Phone Number
  - Email
  - Website
  - Cuisine Type
  - Price Range
  - Opening Hours
  - Capacity
  - Facilities (WiFi, Parking, etc.)
  - Dietary Options (Halal, Vegan, etc.)
  - Average Rating
  - Total Reviews
  - Images
  - Created/Updated Timestamps

### D3: Reservations
- **Description**: Stores reservation bookings and status
- **Data Elements**:
  - Reservation ID (Primary Key)
  - User ID (Foreign Key)
  - Restaurant ID (Foreign Key)
  - Reservation Date
  - Reservation Time
  - Party Size
  - Status (Pending, Confirmed, Cancelled)
  - Special Requests
  - Confirmation Code
  - Created/Updated Timestamps

### D4: Reviews
- **Description**: Stores user reviews and ratings
- **Data Elements**:
  - Review ID (Primary Key)
  - User ID (Foreign Key)
  - Restaurant ID (Foreign Key)
  - Rating (1-5)
  - Title
  - Content
  - Visit Date
  - Created/Updated Timestamps

### D5: Favorites
- **Description**: Stores user favorite restaurants
- **Data Elements**:
  - Favorite ID (Primary Key)
  - User ID (Foreign Key)
  - Restaurant ID (Foreign Key)
  - Created Timestamp

### D6: Menu Items
- **Description**: Stores restaurant menu information
- **Data Elements**:
  - Menu Item ID (Primary Key)
  - Restaurant ID (Foreign Key)
  - Name
  - Description
  - Price
  - Category
  - Dietary Tags
  - Image
  - Available Status
  - Created/Updated Timestamps

### D7: Payments
- **Description**: Stores down payment transactions
- **Data Elements**:
  - Payment ID (Primary Key)
  - Reservation ID (Foreign Key)
  - User ID (Foreign Key)
  - Amount
  - Currency
  - Payment Method
  - Payment Gateway
  - Transaction ID
  - Status
  - Gateway Response
  - Paid At
  - Created/Updated Timestamps

## External Entities

### 1. Users (Customers)
- **Role**: Primary system users who search, book, and review restaurants
- **Interactions**:
  - Input: Registration data, search criteria, reservation requests, reviews
  - Output: Restaurant information, booking confirmations, email notifications

### 2. Restaurant Owners/Staff
- **Role**: Manage restaurant information and view reservations
- **Interactions**:
  - Input: Restaurant data, menu updates, availability changes
  - Output: Reservation notifications, customer reviews

### 3. Email Service (Brevo)
- **Role**: External service for sending email notifications
- **Interactions**:
  - Input: Email templates and recipient data
  - Output: Delivered emails (confirmations, notifications)

### 4. Geocoding Service
- **Role**: External service for location-based features
- **Interactions**:
  - Input: Address data
  - Output: Latitude/longitude coordinates

### 5. Image Storage (Cloudflare R2)
- **Role**: External service for storing and serving images
- **Interactions**:
  - Input: Image files (restaurant photos, menu items)
  - Output: Image URLs for display

### 6. Payment Gateway Services
- **Role**: Process down payments for restaurant reservations
- **Interactions**:
  - Input: Payment requests, user payment details
  - Output: Payment confirmations, transaction status updates

## Data Flow Rules

### Authentication Flow
1. User provides credentials → System validates against D1:Users
2. Valid credentials → Generate session token
3. Invalid credentials → Return error message

### Search Flow
1. User enters search criteria → System queries D2:Restaurants
2. Apply filters and sorting → Return filtered results
3. User selects restaurant → Display detailed information

### Reservation Flow
1. User selects date/time → Check availability in D2:Restaurants
2. Available slot → Create reservation in D3:Reservations
3. Send confirmation email via Email Service
4. Update restaurant capacity/availability

### Review Flow
1. User submits review → Validate user authentication
2. Store review in D4:Reviews
3. Update restaurant average rating in D2:Restaurants
4. Display updated rating to other users

### Favorite Flow
1. User favorites restaurant → Store in D5:Favorites
2. User unfavorites → Remove from D5:Favorites
3. Display favorite status in restaurant listings

### Payment Flow
1. User selects restaurant with down payment → Check payment requirements
2. User initiates payment → Redirect to payment gateway
3. Payment gateway processes payment → Send webhook notification
4. System verifies payment → Update reservation status
5. Send payment confirmation email → Complete reservation process

## Security Considerations

### Data Protection
- All passwords encrypted using Devise bcrypt
- CSRF protection on all forms
- SQL injection prevention through parameterized queries
- XSS protection through Rails built-in sanitization

### Access Control
- Authentication required for reservations, reviews, favorites
- Users can only access their own data
- Admin access controls for restaurant management

### Data Validation
- Input validation on all user data
- Email format validation
- Phone number format validation
- Date/time validation for reservations

## Performance Considerations

### Database Optimization
- Indexes on frequently queried fields (email, restaurant_id, user_id)
- Pagination for large result sets
- Database connection pooling

### Caching Strategy
- Fragment caching for restaurant listings
- Page caching for static content
- Asset pipeline optimization

### External Service Integration
- Timeout handling for geocoding requests
- Retry logic for email delivery
- CDN for image delivery

## Monitoring and Logging

### System Monitoring
- Application performance monitoring
- Database query performance
- External service response times

### Audit Trail
- User authentication events
- Reservation creation/cancellation
- Review submission/deletion
- Admin actions

This DFD provides a comprehensive view of how data flows through the Restaurant Discovery Platform, ensuring all stakeholders understand the system's data processing and storage mechanisms.
