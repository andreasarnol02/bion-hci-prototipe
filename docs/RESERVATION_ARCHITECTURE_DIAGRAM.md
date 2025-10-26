# Diagram Arsitektur Sistem Reservasi Real-time

## 🏗️ Arsitektur Keseluruhan

```mermaid
graph TB
    subgraph "Frontend Layer"
        UI[ViewComponent UI Components]
        JS[Stimulus Controllers]
        CSS[Tailwind CSS]
    end
    
    subgraph "Controller Layer"
        RC[ReservationsController]
        RSC[RestaurantsController]
        AC[ApplicationController]
    end
    
    subgraph "Model Layer"
        R[Reservation Model]
        REST[Restaurant Model]
        U[User Model]
        P[Payment Model]
    end
    
    subgraph "Database Layer"
        DB[(SQLite/PostgreSQL)]
        CACHE[Redis Cache]
    end
    
    subgraph "External Services"
        EMAIL[Email Service]
        PAYMENT[Payment Gateway]
        STORAGE[File Storage]
    end
    
    UI --> JS
    JS --> RC
    RC --> R
    RC --> REST
    R --> DB
    REST --> DB
    RC --> EMAIL
    RC --> PAYMENT
    REST --> STORAGE
    RC --> CACHE
```

## 🔄 Real-time Flow Diagram

```mermaid
sequenceDiagram
    participant U as User
    participant JS as JavaScript Controller
    participant C as ReservationsController
    participant M as Reservation Model
    participant DB as Database
    participant E as Email Service

    U->>JS: Select Date
    JS->>C: AJAX Request (available_times)
    C->>DB: Query existing reservations
    DB-->>C: Return availability data
    C-->>JS: Return time slots HTML
    JS-->>U: Update time slots display

    U->>JS: Submit Reservation Form
    JS->>C: POST /reservations
    C->>M: Create reservation
    M->>DB: Save reservation
    DB-->>M: Confirmation
    M-->>C: Success response
    C->>E: Send confirmation email
    C-->>JS: Return confirmation modal
    JS-->>U: Show success message
```

## 🎨 Component Architecture

```mermaid
graph TD
    subgraph "UI Components"
        BC[Button Component]
        CC[Card Component]
        IC[Input Component]
        AC[Alert Component]
        RC[Restaurant Card Component]
    end
    
    subgraph "Form Components"
        RF[Reservation Form]
        DS[Date Selection]
        TS[Time Slots]
        PS[Party Size Selection]
    end
    
    subgraph "Modal Components"
        CM[Confirmation Modal]
        PM[Payment Modal]
        EM[Error Modal]
    end
    
    BC --> RF
    CC --> RF
    IC --> RF
    AC --> RF
    RF --> DS
    RF --> TS
    RF --> PS
    RF --> CM
    RF --> PM
    RF --> EM
```

## 🔧 Data Flow Architecture

```mermaid
graph LR
    subgraph "User Interface"
        FORM[Reservation Form]
        JS[JavaScript Controller]
    end
    
    subgraph "Backend Processing"
        CTRL[ReservationsController]
        MODEL[Reservation Model]
        VALID[Validation Layer]
    end
    
    subgraph "Data Persistence"
        DB[(Database)]
        CACHE[(Redis Cache)]
    end
    
    subgraph "External Integration"
        EMAIL[Email Service]
        PAYMENT[Payment Gateway]
    end
    
    FORM --> JS
    JS --> CTRL
    CTRL --> VALID
    VALID --> MODEL
    MODEL --> DB
    MODEL --> CACHE
    MODEL --> EMAIL
    MODEL --> PAYMENT
    DB --> CTRL
    CTRL --> JS
    JS --> FORM
```

## 🚀 Deployment Architecture

```mermaid
graph TB
    subgraph "Client Side"
        BROWSER[Web Browser]
        MOBILE[Mobile Browser]
    end
    
    subgraph "Load Balancer"
        LB[Nginx/Cloudflare]
    end
    
    subgraph "Application Server"
        RAILS[Rails Application]
        REDIS[Redis Cache]
    end
    
    subgraph "Database Layer"
        DB[(PostgreSQL)]
        BACKUP[(Database Backup)]
    end
    
    subgraph "External Services"
        EMAIL[SendGrid Email]
        STORAGE[Cloudflare R2]
        PAYMENT[Payment Gateways]
    end
    
    BROWSER --> LB
    MOBILE --> LB
    LB --> RAILS
    RAILS --> REDIS
    RAILS --> DB
    RAILS --> EMAIL
    RAILS --> STORAGE
    RAILS --> PAYMENT
    DB --> BACKUP
```

## 🔐 Security Architecture

```mermaid
graph TD
    subgraph "Authentication Layer"
        DEVISE[Devise Authentication]
        SESSION[Session Management]
        CSRF[CSRF Protection]
    end
    
    subgraph "Authorization Layer"
        AUTH[User Authorization]
        OWNER[Resource Ownership]
        ADMIN[Admin Access]
    end
    
    subgraph "Data Protection"
        VALID[Input Validation]
        SANITIZE[Data Sanitization]
        ENCRYPT[Data Encryption]
    end
    
    subgraph "Network Security"
        HTTPS[HTTPS/TLS]
        CORS[CORS Policy]
        CSP[Content Security Policy]
    end
    
    DEVISE --> AUTH
    SESSION --> OWNER
    CSRF --> VALID
    AUTH --> SANITIZE
    OWNER --> ENCRYPT
    VALID --> HTTPS
    SANITIZE --> CORS
    ENCRYPT --> CSP
```

## 📊 Performance Monitoring

```mermaid
graph LR
    subgraph "Application Metrics"
        RESPONSE[Response Time]
        THROUGHPUT[Request Throughput]
        ERROR[Error Rate]
    end
    
    subgraph "Database Metrics"
        QUERY[Query Performance]
        CONNECTION[Connection Pool]
        CACHE_HIT[Cache Hit Rate]
    end
    
    subgraph "User Experience"
        LOAD_TIME[Page Load Time]
        INTERACTION[User Interaction]
        CONVERSION[Conversion Rate]
    end
    
    RESPONSE --> QUERY
    THROUGHPUT --> CONNECTION
    ERROR --> CACHE_HIT
    QUERY --> LOAD_TIME
    CONNECTION --> INTERACTION
    CACHE_HIT --> CONVERSION
```

## 🔄 State Management Flow

```mermaid
stateDiagram-v2
    [*] --> Browsing: User visits restaurant
    Browsing --> Selecting: User clicks "Make Reservation"
    Selecting --> DateSelection: Form loads
    DateSelection --> TimeSelection: Date selected
    TimeSelection --> PartySize: Time selected
    PartySize --> Review: Party size selected
    Review --> Payment: Form submitted
    Payment --> Confirmed: Payment completed
    Payment --> Cancelled: Payment failed
    Confirmed --> [*]: Reservation confirmed
    Cancelled --> Selecting: Return to form
```

## 🎯 Business Logic Flow

```mermaid
flowchart TD
    START([User starts reservation]) --> CHECK_AUTH{User authenticated?}
    CHECK_AUTH -->|No| LOGIN[Redirect to login]
    CHECK_AUTH -->|Yes| LOAD_FORM[Load reservation form]
    
    LOGIN --> LOAD_FORM
    LOAD_FORM --> SELECT_DATE[User selects date]
    SELECT_DATE --> UPDATE_TIMES[Update available times]
    UPDATE_TIMES --> SELECT_TIME[User selects time]
    SELECT_TIME --> SELECT_PARTY[User selects party size]
    SELECT_PARTY --> VALIDATE{Validate inputs}
    
    VALIDATE -->|Invalid| SHOW_ERRORS[Show validation errors]
    SHOW_ERRORS --> SELECT_DATE
    VALIDATE -->|Valid| CHECK_PAYMENT{Payment required?}
    
    CHECK_PAYMENT -->|Yes| PAYMENT_FLOW[Redirect to payment]
    CHECK_PAYMENT -->|No| CONFIRM[Confirm reservation]
    PAYMENT_FLOW --> PAYMENT_SUCCESS{Payment successful?}
    PAYMENT_SUCCESS -->|No| PAYMENT_FAILED[Show payment error]
    PAYMENT_SUCCESS -->|Yes| CONFIRM
    PAYMENT_FAILED --> SELECT_DATE
    
    CONFIRM --> SAVE_DB[Save to database]
    SAVE_DB --> SEND_EMAIL[Send confirmation email]
    SEND_EMAIL --> SUCCESS[Show success message]
    SUCCESS --> END([Reservation complete])
```

## 🔧 Error Handling Architecture

```mermaid
graph TD
    subgraph "Error Types"
        VALIDATION[Validation Errors]
        NETWORK[Network Errors]
        DATABASE[Database Errors]
        EXTERNAL[External Service Errors]
    end
    
    subgraph "Error Handling"
        CATCH[Error Catching]
        LOG[Error Logging]
        RECOVER[Error Recovery]
    end
    
    subgraph "User Experience"
        DISPLAY[Error Display]
        RETRY[Retry Mechanism]
        FALLBACK[Fallback Options]
    end
    
    VALIDATION --> CATCH
    NETWORK --> CATCH
    DATABASE --> CATCH
    EXTERNAL --> CATCH
    CATCH --> LOG
    LOG --> RECOVER
    RECOVER --> DISPLAY
    DISPLAY --> RETRY
    RETRY --> FALLBACK
```

## 📱 Mobile-First Architecture

```mermaid
graph TB
    subgraph "Mobile Interface"
        TOUCH[Touch Interactions]
        GESTURE[Gesture Support]
        RESPONSIVE[Responsive Design]
    end
    
    subgraph "Performance"
        LAZY[Lazy Loading]
        CACHE[Client-side Caching]
        OFFLINE[Offline Support]
    end
    
    subgraph "Mobile Features"
        GPS[Location Services]
        CAMERA[Camera Integration]
        PUSH[Push Notifications]
    end
    
    TOUCH --> LAZY
    GESTURE --> CACHE
    RESPONSIVE --> OFFLINE
    LAZY --> GPS
    CACHE --> CAMERA
    OFFLINE --> PUSH
```

Diagram-diagram ini menunjukkan kompleksitas dan integrasi berbagai komponen dalam sistem reservasi real-time, mulai dari arsitektur keseluruhan hingga detail implementasi spesifik untuk mobile dan security.
