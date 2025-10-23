# Component Diagram - Restaurant Discovery Platform

## Overview

This document presents the comprehensive Component Diagram for the Restaurant Discovery Platform, showing all system components, their interfaces, dependencies, and interactions within the application architecture.

## System Architecture

The Restaurant Discovery Platform follows a modern web application architecture with clear separation of concerns:

- **Presentation Layer**: Views, Components, and UI elements
- **Controller Layer**: Request handling and business logic coordination
- **Model Layer**: Data models and business rules
- **Service Layer**: External integrations and business services
- **Infrastructure Layer**: Database, caching, and deployment components

## Component Diagram

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    RESTAURANT DISCOVERY PLATFORM                                │
│                                        COMPONENT DIAGRAM                                        │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                        CLIENT LAYER                                             │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    WEB BROWSER (CLIENT)                                        │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                              USER INTERFACE COMPONENTS                                 │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Navigation    │  │   Search Bar    │  │   Filter Panel  │  │   Map View      │   │   │
│  │  │   Component     │  │   Component     │  │   Component     │  │   Component     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │ Restaurant      │  │   Reservation   │  │   Review Form   │  │   User Profile  │   │   │
│  │  │ Card Component  │  │   Component     │  │   Component     │  │   Component     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Star Rating   │  │   Image Gallery │  │   Menu Display  │  │   Admin Panel   │   │   │
│  │  │   Component     │  │   Component     │  │   Component     │  │   Component     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                              JAVASCRIPT CONTROLLERS                                   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Search        │  │   Reservation   │  │   Review Form   │  │   Map           │   │   │
│  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Controller    │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Star Rating   │  │   Image Upload  │  │   Form          │  │   View Toggle   │   │   │
│  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Controller    │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
                                                    │
                                                    │ HTTP/HTTPS
                                                    │ REST API
                                                    │ WebSocket (Turbo)
                                                    ▼
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                        SERVER LAYER                                            │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    RAILS APPLICATION                                          │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    CONTROLLER LAYER                                    │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Application   │  │   Home          │  │   Restaurants   │  │   Reservations  │   │   │
│  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Controller    │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Reviews       │  │   Users         │  │   Sessions       │  │   Pages         │   │   │
│  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Controller    │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Payments      │  │   Webhooks      │  │   Notifications │  │   Admin         │   │   │
│  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Payments      │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────────────────────────────────────────────────────────────────────┐   │   │
│  │  │                              ADMIN CONTROLLERS                                │   │   │
│  │  │                                                                                 │   │   │
│  │  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐ │   │   │
│  │  │  │   Admin        │  │   Admin         │  │   Admin         │  │   Admin         │ │   │   │
│  │  │  │   Base         │  │   Dashboard     │  │   Restaurants   │  │   Users         │ │   │   │
│  │  │  │   Controller    │  │   Controller    │  │   Controller    │  │   Controller    │ │   │   │
│  │  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘ │   │   │
│  │  └─────────────────────────────────────────────────────────────────────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                      MODEL LAYER                                      │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Application   │  │   User          │  │   AdminUser     │  │   Restaurant    │   │   │
│  │  │   Record        │  │   Model         │  │   Model         │  │   Model         │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Reservation  │  │   Review        │  │   MenuItem      │  │   Favorite      │   │   │
│  │  │   Model        │  │   Model         │  │   Model         │  │   Model         │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Restaurant   │  │   Dietary       │  │   MenuItem      │  │   Restaurant    │   │   │
│  │  │   Feature      │  │   Option        │  │   Dietary       │  │   Restaurant    │   │   │
│  │  │   Model        │  │   Model         │  │   Option        │  │   Feature       │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Payment       │  │   Payment       │  │   Payment       │  │   Payment       │   │   │
│  │  │   Model         │  │   Gateway       │  │   Status        │  │   Refund        │   │   │
│  │  │                 │  │   Service       │  │   Tracker       │  │   Service       │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    VIEW LAYER                                          │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Layouts       │  │   Home Views    │  │   Restaurant    │  │   Reservation    │   │   │
│  │  │   (ERB)         │  │   (ERB)         │  │   Views (ERB)   │  │   Views (ERB)   │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Review        │  │   User Views    │  │   Admin Views   │  │   Shared        │   │   │
│  │  │   Views (ERB)   │  │   (ERB)         │  │   (ERB)         │  │   Views (ERB)   │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                  COMPONENT LAYER                                       │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Application   │  │   Restaurant    │  │   UI            │  │   UI            │   │   │
│  │  │   Component     │  │   Card          │  │   Button        │  │   Input         │   │   │
│  │  │   (Base)        │  │   Component     │  │   Component     │  │   Component     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   UI Card       │  │   UI Modal      │  │   UI Alert      │  │   UI Badge      │   │   │
│  │  │   Component     │  │   Component     │  │   Component     │  │   Component     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
                                                    │
                                                    │ Database Queries
                                                    │ ORM Operations
                                                    ▼
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    DATA LAYER                                                  │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    DATABASE SYSTEM                                            │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    SQLITE DATABASE                                     │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Users         │  │   Restaurants  │  │   Reservations  │  │   Reviews        │   │   │
│  │  │   Table         │  │   Table        │  │   Table         │  │   Table         │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Menu Items    │  │   Favorites    │  │   Restaurant    │  │   Dietary       │   │   │
│  │  │   Table         │  │   Table         │  │   Features     │  │   Options       │   │   │
│  │  │                 │  │                 │  │   Table        │  │   Table         │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Admin Users  │  │   Menu Item    │  │   Restaurant    │  │   Active        │   │   │
│  │  │   Table        │  │   Dietary      │  │   Restaurant    │  │   Storage       │   │   │
│  │  │                │  │   Options      │  │   Features      │  │   (Images)      │   │   │
│  │  │                │  │   Table         │  │   Table         │  │                 │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
                                                    │
                                                    │ File Storage
                                                    │ Image Processing
                                                    ▼
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    EXTERNAL SERVICES                                           │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    CLOUD SERVICES                                              │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    EMAIL SERVICE                                       │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Brevo        │  │   Email         │  │   Notification  │  │   Confirmation  │   │   │
│  │  │   API           │  │   Templates     │  │   Service       │  │   Service       │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    STORAGE SERVICE                                      │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Cloudflare    │  │   Image         │  │   File          │  │   CDN           │   │   │
│  │  │   R2 Storage    │  │   Processing    │  │   Management   │  │   Service       │   │   │
│  │  │   + Reverse     │  │   + DNS         │  │   + SSL         │  │   + Proxy       │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    MAPPING SERVICE                                      │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Google Maps   │  │   Geocoding     │  │   Location      │  │   Directions     │   │   │
│  │  │   JavaScript    │  │   Service       │  │   Service       │  │   Service       │   │   │
│  │  │   API           │  │                 │  │                 │  │                 │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
                                                    │
                                                    │ HTTPS API Calls
                                                    │ Authentication
                                                    ▼
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    DEPLOYMENT LAYER                                           │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    CONTAINER SYSTEM                                           │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    DOCKER CONTAINER                                    │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Rails App     │  │   Puma Server   │  │   Asset         │  │   Database      │   │   │
│  │  │   Container     │  │   Container     │  │   Pipeline      │  │   Container     │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────────────────────┐   │
│  │                                    ORCHESTRATION                                      │   │
│  │                                                                                         │   │
│  │  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐   │   │
│  │  │   Kamal         │  │   Docker        │  │   Load          │  │   SSL            │   │   │
│  │  │   Deploy        │  │   Registry      │  │   Balancer      │  │   Certificate    │   │   │
│  │  └─────────────────┘  └─────────────────┘  └─────────────────┘  └─────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
```

## Component Relationships

### 1. Client-Server Communication
- **HTTP/HTTPS**: RESTful API communication
- **WebSocket**: Real-time updates via Turbo
- **AJAX**: Asynchronous form submissions
- **JSON**: Data exchange format

### 2. Controller Dependencies
- **ApplicationController**: Base controller with common functionality
- **Admin::BaseController**: Admin-specific base with authentication
- **Authentication**: Devise integration for user management
- **Authorization**: Role-based access control

### 3. Model Relationships
- **ActiveRecord**: ORM for database operations
- **Associations**: has_many, belongs_to, has_many_through
- **Validations**: Data integrity and business rules
- **Callbacks**: Automatic data processing

### 4. View Components
- **ViewComponent**: Reusable UI components
- **ERB Templates**: Server-side rendering
- **Stimulus Controllers**: Client-side interactivity
- **Turbo Streams**: Dynamic content updates

### 5. External Service Integration
- **Brevo**: Email delivery service
- **Cloudflare R2**: File storage and CDN
- **Google Maps**: Location services and mapping
- **Geocoding**: Address to coordinates conversion
- **Payment Gateways**: Indonesian payment processing (Midtrans, DANA, OVO, GoPay)

## Component Interfaces

### 1. User Interface Components
```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    UI COMPONENT INTERFACES                                     │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    BUTTON COMPONENT                                            │
│                                                                                                 │
│  Interface: Ui::ButtonComponent                                                                  │
│  Dependencies: ApplicationComponent                                                             │
│  Props: variant, size, disabled, loading, full_width, href, method, confirm                    │
│  Events: click, submit, form submission                                                        │
│  Styling: Tailwind CSS classes with variants                                                   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    INPUT COMPONENT                                             │
│                                                                                                 │
│  Interface: Ui::InputComponent                                                                  │
│  Dependencies: ApplicationComponent                                                             │
│  Props: type, name, value, placeholder, required, disabled, error                              │
│  Events: input, change, focus, blur                                                            │
│  Styling: Form styling with validation states                                                  │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    CARD COMPONENT                                              │
│                                                                                                 │
│  Interface: Ui::CardComponent                                                                   │
│  Dependencies: ApplicationComponent                                                             │
│  Props: padding, shadow, border, background                                                    │
│  Content: Block content with header, body, footer                                               │
│  Styling: Flexible card layouts with consistent spacing                                         │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
```

### 2. Controller Interfaces
```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                  CONTROLLER INTERFACES                                         │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                RESTAURANTS CONTROLLER                                          │
│                                                                                                 │
│  Interface: RestaurantsController                                                              │
│  Dependencies: ApplicationController                                                            │
│  Actions: index, show, favorite, unfavorite, available_times                                   │
│  Parameters: search, filters, pagination, sorting                                              │
│  Responses: HTML, JSON, Turbo Stream                                                            │
│  Authentication: Optional for public actions                                                    │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                RESERVATIONS CONTROLLER                                         │
│                                                                                                 │
│  Interface: ReservationsController                                                             │
│  Dependencies: ApplicationController, User authentication                                      │
│  Actions: index, show, new, create, cancel                                                     │
│  Parameters: restaurant_id, date, time, party_size, special_requests                          │
│  Responses: HTML, Turbo Stream, JSON                                                           │
│  Authentication: Required for all actions                                                      │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
```

### 3. Model Interfaces
```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    MODEL INTERFACES                                            │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    RESTAURANT MODEL                                            │
│                                                                                                 │
│  Interface: Restaurant                                                                          │
│  Dependencies: ApplicationRecord, FriendlyId, Geocoder                                         │
│  Associations: has_many reservations, reviews, menu_items, favorites                           │
│  Validations: name, description, address, phone, email, cuisine_type, price_range                │
│  Methods: average_rating, total_reviews, open_now?, feature_names                             │
│  Scopes: by_cuisine, by_price_range, by_rating, with_feature                                   │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                    USER MODEL                                                  │
│                                                                                                 │
│  Interface: User                                                                                │
│  Dependencies: ApplicationRecord, Devise                                                       │
│  Associations: has_many reservations, reviews, favorites                                       │
│  Validations: name, email, phone, preferred_language                                            │
│  Methods: set_default_language                                                                 │
│  Authentication: Devise modules (database_authenticatable, registerable, etc.)                │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘
```

## Data Flow Between Components

### 1. User Request Flow
```
User Browser → Rails Router → Controller → Model → Database
                ↓
            View/Component → HTML/JSON Response → User Browser
```

### 2. Authentication Flow
```
User Login → Devise Controller → User Model → Session Management
                ↓
            Authentication Check → Authorized Access → Protected Resources
```

### 3. Search and Filter Flow
```
Search Request → RestaurantsController → Restaurant Model → Database Query
                    ↓
                Filtered Results → View Components → User Interface
```

### 4. Reservation Flow
```
Reservation Request → ReservationsController → Validation → Database Storage
                        ↓
                    Email Notification → Brevo → User Email
```

## External Service Integration

### 1. Email Service (Brevo)
- **Purpose**: Email delivery for confirmations and notifications
- **Integration**: Rails ActionMailer with Brevo API
- **Templates**: HTML email templates with dynamic content
- **Authentication**: API key-based authentication

### 2. Storage Service (Cloudflare R2)
- **Purpose**: File storage for restaurant images and menu items
- **Integration**: Active Storage with S3-compatible API
- **Features**: Image processing, CDN delivery, file management
- **Authentication**: Access key and secret key

### 3. Infrastructure Service (Cloudflare)
- **Purpose**: Reverse proxy, DNS management, and SSL termination
- **Integration**: Cloudflare proxy configuration
- **Features**: DDoS protection, caching, SSL certificates, DNS management
- **Authentication**: Cloudflare API tokens

### 4. Mapping Service (Google Maps)
- **Purpose**: Location services, geocoding, and interactive maps
- **Integration**: JavaScript API with server-side geocoding
- **Features**: Restaurant location display, directions, "near me" functionality
- **Authentication**: API key with domain restrictions

## Security Components

### 1. Authentication System
- **Devise**: User authentication and session management
- **Admin Authentication**: Separate admin user system
- **Email Confirmation**: Account verification process
- **Password Security**: Encrypted password storage

### 2. Authorization System
- **Role-Based Access**: Different permission levels
- **Resource Protection**: User-specific data access
- **Admin Privileges**: Super admin, admin, manager roles
- **Action Authorization**: Controller-level permission checks

### 3. Data Protection
- **CSRF Protection**: Cross-site request forgery prevention
- **SQL Injection Prevention**: Parameterized queries
- **XSS Protection**: Input sanitization and output encoding
- **File Upload Security**: Type validation and virus scanning

## Performance Components

### 1. Caching System
- **Fragment Caching**: View component caching
- **Page Caching**: Static content caching
- **Database Caching**: Query result caching
- **Asset Caching**: Static asset optimization

### 2. Database Optimization
- **Indexing**: Database index optimization
- **Query Optimization**: N+1 query prevention
- **Pagination**: Large dataset handling
- **Connection Pooling**: Database connection management

### 3. Asset Pipeline
- **Tailwind CSS**: Utility-first CSS framework
- **JavaScript Bundling**: ESM import maps
- **Image Optimization**: Automatic image processing
- **CDN Integration**: Global content delivery

## Deployment Components

### 1. Container System
- **Docker**: Application containerization
- **Multi-stage Builds**: Optimized container images
- **Environment Configuration**: Production-ready settings
- **Health Checks**: Container monitoring

### 2. Orchestration
- **Kamal**: Deployment orchestration
- **Docker Registry**: Container image storage
- **Load Balancing**: Traffic distribution
- **SSL Termination**: HTTPS security

### 3. Monitoring
- **Application Logs**: Request and error logging
- **Performance Metrics**: Response time monitoring
- **Error Tracking**: Exception monitoring
- **Health Monitoring**: System status checks

This comprehensive component diagram provides a complete view of the Restaurant Discovery Platform's architecture, showing how all components interact to deliver a modern, scalable, and maintainable web application.
