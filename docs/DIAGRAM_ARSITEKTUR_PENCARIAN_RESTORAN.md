# Diagram Arsitektur Sistem Pencarian Restoran

## 🏗️ Arsitektur Keseluruhan Sistem

```mermaid
graph TB
    subgraph "Layer Presentasi"
        UI[Komponen UI ViewComponent]
        JS[Stimulus Controllers]
        CSS[Tailwind CSS]
        MAP[Google Maps Integration]
    end
    
    subgraph "Layer Kontrol"
        RC[RestaurantsController]
        SC[SearchController]
        AC[ApplicationController]
    end
    
    subgraph "Layer Model"
        R[Model Restaurant]
        U[Model User]
        RES[Model Reservation]
    end
    
    subgraph "Layer Database"
        DB[(SQLite/PostgreSQL)]
        CACHE[Redis Cache]
    end
    
    subgraph "Layanan Eksternal"
        GM[Google Maps API]
        GEO[Geolocation API]
        EMAIL[Layanan Email]
    end
    
    UI --> JS
    JS --> RC
    RC --> R
    RC --> GM
    JS --> GEO
    RC --> EMAIL
    R --> DB
    RC --> CACHE
```

## 🔄 Alur Pencarian dan Booking

```mermaid
graph TD
    A[User membuka aplikasi] --> B[Pilih lokasi atau gunakan GPS]
    B --> C[Masukkan kata kunci pencarian]
    C --> D[Terapkan filter]
    D --> E[Lihat hasil dalam daftar]
    E --> F[Toggle ke tampilan peta]
    F --> G[Klik marker di peta]
    G --> H[Lihat detail restoran]
    H --> I[Klik 'Buat Reservasi']
    I --> J[Pilih tanggal dan waktu]
    J --> K[Konfirmasi reservasi]
    K --> L[Terima konfirmasi]
```

## 🎯 Flow Data untuk Pencarian

```mermaid
sequenceDiagram
    participant U as User
    participant JS as Stimulus Controller
    participant C as RestaurantsController
    participant M as Restaurant Model
    participant GM as Google Maps
    participant DB as Database

    U->>JS: Masukkan kata kunci
    JS->>C: GET /restaurants?search=keyword
    C->>M: Query dengan filter
    M->>DB: SELECT restaurants
    DB-->>M: Return results
    M-->>C: Filtered restaurants
    C-->>JS: HTML response
    JS-->>U: Update UI

    U->>JS: Klik "Dekat Saya"
    JS->>GM: Request geolocation
    GM-->>JS: Return coordinates
    JS->>C: GET /restaurants?lat=x&lng=y
    C->>M: Query by location
    M->>DB: SELECT nearby restaurants
    DB-->>M: Return results
    M-->>C: Sorted by distance
    C-->>JS: HTML response
    JS-->>U: Show nearby restaurants
```

## 🗺️ Integrasi Google Maps

```mermaid
graph LR
    subgraph "Google Maps Integration"
        API[Google Maps API]
        MARKER[Custom Markers]
        INFO[Info Windows]
        DIRECTIONS[Directions API]
    end
    
    subgraph "Stimulus Controllers"
        GMC[Google Maps Controller]
        RVC[Restaurant View Controller]
        LOC[Location Controller]
    end
    
    subgraph "Data Flow"
        REST[Restaurant Data]
        COORD[Coordinates]
        FILTER[Filter Results]
    end
    
    API --> GMC
    GMC --> MARKER
    MARKER --> INFO
    INFO --> DIRECTIONS
    REST --> COORD
    COORD --> FILTER
    FILTER --> GMC
    RVC --> LOC
    LOC --> GMC
```

## 🔍 Sistem Filtering

```mermaid
graph TD
    subgraph "Filter Types"
        CUISINE[Jenis Masakan]
        PRICE[Harga]
        RATING[Rating]
        FEATURES[Fitur]
        LOCATION[Lokasi]
        TIME[Waktu Buka]
    end
    
    subgraph "Filter Processing"
        VALIDATE[Validasi Filter]
        QUERY[Query Database]
        SORT[Sorting Results]
    end
    
    subgraph "Results"
        LIST[List View]
        MAP[Map View]
        PAGINATION[Pagination]
    end
    
    CUISINE --> VALIDATE
    PRICE --> VALIDATE
    RATING --> VALIDATE
    FEATURES --> VALIDATE
    LOCATION --> VALIDATE
    TIME --> VALIDATE
    
    VALIDATE --> QUERY
    QUERY --> SORT
    SORT --> LIST
    SORT --> MAP
    LIST --> PAGINATION
    MAP --> PAGINATION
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

## 🔄 Real-time Updates Flow

```mermaid
sequenceDiagram
    participant U as User
    participant JS as Stimulus Controller
    participant C as Controller
    participant M as Model
    participant AC as ActionCable
    participant WS as WebSocket

    U->>JS: Select Date
    JS->>C: Turbo Stream Request
    C->>M: Query availability
    M-->>C: Return times
    C-->>JS: Turbo Stream Response
    JS-->>U: Update time slots

    U->>JS: Submit Reservation
    JS->>C: POST with Turbo Stream
    C->>M: Create reservation
    M->>AC: Broadcast update
    AC->>WS: WebSocket message
    WS-->>JS: Real-time update
    JS-->>U: Show confirmation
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
    
    subgraph "Search Components"
        SF[Search Form]
        FF[Filter Form]
        RF[Results Form]
        MF[Map Form]
    end
    
    subgraph "Modal Components"
        CM[Confirmation Modal]
        PM[Payment Modal]
        EM[Error Modal]
    end
    
    BC --> SF
    CC --> SF
    IC --> SF
    AC --> SF
    SF --> FF
    FF --> RF
    RF --> MF
    RF --> CM
    RF --> PM
    RF --> EM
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
    [*] --> Browsing: User membuka aplikasi
    Browsing --> Searching: User memasukkan kata kunci
    Searching --> Filtering: User menerapkan filter
    Filtering --> Viewing: User melihat hasil
    Viewing --> MapView: User toggle ke peta
    MapView --> DetailView: User klik marker
    DetailView --> Booking: User klik "Buat Reservasi"
    Booking --> Payment: Form reservasi
    Payment --> Confirmed: Reservasi dikonfirmasi
    Confirmed --> [*]: Proses selesai
```

## 🎯 Business Logic Flow

```mermaid
flowchart TD
    START([User mulai pencarian]) --> CHECK_AUTH{User terautentikasi?}
    CHECK_AUTH -->|Tidak| LOGIN[Redirect ke login]
    CHECK_AUTH -->|Ya| SEARCH[Pencarian restoran]
    
    LOGIN --> SEARCH
    SEARCH --> FILTER[Terapkan filter]
    FILTER --> LOCATION{Cek lokasi?}
    LOCATION -->|Ya| NEARBY[Cari restoran terdekat]
    LOCATION -->|Tidak| ALL[Semua restoran]
    
    NEARBY --> RESULTS[Tampilkan hasil]
    ALL --> RESULTS
    RESULTS --> VIEW{View mode?}
    VIEW -->|List| LIST_VIEW[Tampilkan daftar]
    VIEW -->|Map| MAP_VIEW[Tampilkan peta]
    
    LIST_VIEW --> SELECT[Pilih restoran]
    MAP_VIEW --> SELECT
    SELECT --> DETAIL[Lihat detail]
    DETAIL --> BOOK[Buat reservasi]
    BOOK --> CONFIRM[Konfirmasi]
    CONFIRM --> SUCCESS[Berhasil]
    SUCCESS --> END([Selesai])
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
        MAPS[Google Maps API]
    end
    
    BROWSER --> LB
    MOBILE --> LB
    LB --> RAILS
    RAILS --> REDIS
    RAILS --> DB
    RAILS --> EMAIL
    RAILS --> STORAGE
    RAILS --> MAPS
    DB --> BACKUP
```

## 🎨 User Interface Flow

```mermaid
graph TD
    subgraph "Search Interface"
        SEARCH_BAR[Search Bar]
        FILTER_BTN[Filter Button]
        SORT_DROP[Sort Dropdown]
    end
    
    subgraph "Results Interface"
        LIST_VIEW[List View]
        MAP_VIEW[Map View]
        TOGGLE[View Toggle]
    end
    
    subgraph "Detail Interface"
        RESTAURANT_CARD[Restaurant Card]
        BOOK_BTN[Book Button]
        FAVORITE_BTN[Favorite Button]
    end
    
    subgraph "Booking Interface"
        DATE_PICKER[Date Picker]
        TIME_SLOTS[Time Slots]
        PARTY_SIZE[Party Size]
        CONFIRM[Confirm Button]
    end
    
    SEARCH_BAR --> LIST_VIEW
    FILTER_BTN --> LIST_VIEW
    SORT_DROP --> LIST_VIEW
    LIST_VIEW --> MAP_VIEW
    MAP_VIEW --> TOGGLE
    TOGGLE --> LIST_VIEW
    LIST_VIEW --> RESTAURANT_CARD
    RESTAURANT_CARD --> BOOK_BTN
    BOOK_BTN --> DATE_PICKER
    DATE_PICKER --> TIME_SLOTS
    TIME_SLOTS --> PARTY_SIZE
    PARTY_SIZE --> CONFIRM
```

Diagram-diagram ini menunjukkan kompleksitas dan integrasi berbagai komponen dalam sistem pencarian restoran dengan peta dan booking, mulai dari arsitektur keseluruhan hingga detail implementasi spesifik untuk mobile, security, dan user experience.
