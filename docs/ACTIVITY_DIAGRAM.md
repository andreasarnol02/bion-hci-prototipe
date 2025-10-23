# Activity Diagram - Restaurant Discovery Platform

## Overview

This document presents the comprehensive Activity Diagrams for the Restaurant Discovery Platform, showing the detailed workflows and decision points for all major user interactions and system processes.

## System Workflows

The Restaurant Discovery Platform includes several key workflows:

1. **User Registration and Authentication**
2. **Restaurant Search and Discovery**
3. **Reservation Booking Process**
4. **Review and Rating System**
5. **Favorite Management**
6. **Admin Management**

---

## 1. User Registration and Authentication Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              USER REGISTRATION AND AUTHENTICATION                               │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User visits │
                    │   website   │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User clicks │
                    │  "Sign Up"  │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Display     │
                    │Registration │
                    │   Form      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User fills  │
                    │   form      │
                    │ (name, email│
                    │  password)  │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Validate    │
                    │   form      │
                    │   data      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │   Valid?    │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   Valid     │ │  Invalid    │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Create user │ │ Show error  │
            │   account   │ │  messages   │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Send email  │       │
            │confirmation │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ User clicks │       │
            │confirmation │       │
            │    link     │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Activate    │       │
            │   account   │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Redirect to │       │
            │ login page  │       │
            └─────────────┘       │
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User enters │
                    │ credentials │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Validate    │
                    │ credentials │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Valid       │
                    │ credentials?│
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   Valid     │ │  Invalid    │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Create      │ │ Show error  │
            │  session    │ │  message    │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Redirect to │       │
            │   home      │       │
            │   page      │       │
            └─────────────┘       │
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 2. Restaurant Search and Discovery Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              RESTAURANT SEARCH AND DISCOVERY                                    │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User visits │
                    │ restaurant  │
                    │   page      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User enters │
                    │ search term │
                    │ (optional)  │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User clicks │
                    │   search    │
                    │   button    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Query       │
                    │ restaurant  │
                    │  database   │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Apply       │
                    │  filters    │
                    │ (cuisine,   │
                    │  price,     │
                    │  rating)    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Apply       │
                    │ location    │
                    │  filter     │
                    │ (optional)  │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Sort        │
                    │ results     │
                    │ (rating,    │
                    │  price,     │
                    │  distance)  │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Display     │
                    │ restaurant  │
                    │   list      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User clicks │
                    │ restaurant  │
                    │   card      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Load        │
                    │ restaurant  │
                    │  details    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Display     │
                    │ restaurant  │
                    │   page      │
                    │ (info, menu,│
                    │  reviews,   │
                    │  photos)    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User action │
                    │  decision   │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Make        │ │ Add to      │
            │reservation  │ │ favorites   │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Go to       │ │ Update      │
            │reservation  │ │ favorites   │
            │ workflow    │ │   list      │
            └─────────────┘ └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 3. Reservation Booking Process Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                RESERVATION BOOKING PROCESS                                      │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User clicks │
                    │ "Make       │
                    │Reservation" │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │authenticated│
                    │     ?       │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   No        │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Redirect to │ │ Display     │
            │ login page  │ │reservation  │
            └─────────────┘ │   form      │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │ logged in?  │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    No       │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    End      │ │ User        │
            └─────────────┘ │ selects     │
                    │       │   date      │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ Load        │
                    │       │ available   │
                    │       │   times     │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ User        │
                    │       │ selects     │
                    │       │   time      │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ User        │
                    │       │ enters      │
                    │       │ party size  │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ User        │
                    │       │ enters      │
                    │       │ special     │
                    │       │ requests    │
                    │       │(optional)   │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ Validate    │
                    │       │ reservation │
                    │       │   data      │
                    │       └─────────────┘
                    │             │
                    │             ▼
                    │       ┌─────────────┐
                    │       │ Valid       │
                    │       │   data?     │
                    │       └─────────────┘
                    │             │
                    │       ┌──────┴──────┐
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │   Valid     │ │  Invalid    │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │ Create      │ │ Show error  │
                    │ │reservation  │ │  messages   │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             │
                    │ ┌─────────────┐     │
                    │ │ Generate    │     │
                    │ │confirmation │     │
                    │ │   code      │     │
                    │ └─────────────┘     │
                    │       │             │
                    │       ▼             │
                    │ ┌─────────────┐     │
                    │ │ Send        │     │
                    │ │confirmation │     │
                    │ │   email     │     │
                    │ └─────────────┘     │
                    │       │             │
                    │       ▼             │
                    │ ┌─────────────┐     │
                    │ │ Display     │     │
                    │ │confirmation │     │
                    │ │   page      │     │
                    │ └─────────────┘     │
                    │       │             │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 4. Down Payment Processing Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              DOWN PAYMENT PROCESSING                                             │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Restaurant  │
                    │ requires    │
                    │ down        │
                    │ payment?    │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    Yes      │ │     No      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Display     │ │ Continue    │
            │ down        │ │ with normal │
            │ payment     │ │ reservation │
            │ amount      │ │   process   │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ User        │       │
            │ selects     │       │
            │ payment     │       │
            │ method      │       │
            │ (DANA/OVO/  │       │
            │  GoPay/     │       │
            │  Midtrans)  │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Initialize  │       │
            │ payment     │       │
            │ gateway     │       │
            │ session     │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Redirect to │       │
            │ payment     │       │
            │ gateway     │       │
            │ interface  │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ User        │       │
            │ completes   │       │
            │ payment     │       │
            │ on gateway  │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Gateway     │       │
            │ sends       │       │
            │ webhook     │       │
            │ notification│       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Verify      │       │
            │ payment     │       │
            │ status      │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Payment     │       │
            │ successful? │       │
            └─────────────┘       │
                    │             │
            ┌──────┴──────┐       │
            │             │       │
            ▼             ▼       │
    ┌─────────────┐ ┌─────────────┐ │
    │   Success   │ │   Failed    │ │
    └─────────────┘ └─────────────┘ │
            │             │       │
            ▼             ▼       │
    ┌─────────────┐ ┌─────────────┐ │
    │ Create      │ │ Show error  │ │
    │ payment     │ │ message    │ │
    │ record      │ │ and retry   │ │
    │ with        │ │ option     │ │
    │ status      │ └─────────────┘ │
    │ "completed" │                 │
    └─────────────┘                 │
            │                       │
            ▼                       │
    ┌─────────────┐                 │
    │ Update      │                 │
    │ reservation │                 │
    │ status to   │                 │
    │ "confirmed" │                 │
    └─────────────┘                 │
            │                       │
            ▼                       │
    ┌─────────────┐                 │
    │ Send        │                 │
    │ payment     │                 │
    │ confirmation│                 │
    │ email       │                 │
    └─────────────┘                 │
            │                       │
            └───────────────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 5. Review and Rating System Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              REVIEW AND RATING SYSTEM                                          │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User visits │
                    │ restaurant  │
                    │   page      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User clicks │
                    │ "Write      │
                    │ Review"     │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │authenticated│
                    │     ?       │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   No        │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Redirect to │ │ Check if    │
            │ login page  │ │ user has    │
            └─────────────┘ │ already     │
                    │       │ reviewed    │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │ logged in?  │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    No       │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    End      │ │ Already     │
            └─────────────┘ │ reviewed?   │
                    │       └─────────────┘
                    │             │
                    │       ┌──────┴──────┐
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │    Yes      │ │     No      │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │ Show        │ │ Display     │
                    │ │ existing    │ │ review      │
                    │ │ review      │ │   form      │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │    End      │ │ User        │
                    │ └─────────────┘ │ selects     │
                    │       │         │ rating      │
                    │       │         │ (1-5 stars) │
                    │       │         └─────────────┘
                    │       │             │
                    │       │             ▼
                    │       │       ┌─────────────┐
                    │       │       │ User        │
                    │       │       │ enters      │
                    │       │       │ title       │
                    │       │       │(optional)   │
                    │       │       └─────────────┘
                    │       │             │
                    │       │             ▼
                    │       │       ┌─────────────┐
                    │       │       │ User        │
                    │       │       │ enters      │
                    │       │       │ content     │
                    │       │       └─────────────┘
                    │       │             │
                    │       │             ▼
                    │       │       ┌─────────────┐
                    │       │       │ User        │
                    │       │       │ selects     │
                    │       │       │ visit date  │
                    │       │       └─────────────┘
                    │       │             │
                    │       │             ▼
                    │       │       ┌─────────────┐
                    │       │       │ Validate    │
                    │       │       │ review      │
                    │       │       │   data      │
                    │       │       └─────────────┘
                    │       │             │
                    │       │             ▼
                    │       │       ┌─────────────┐
                    │       │       │ Valid       │
                    │       │       │   data?     │
                    │       │       └─────────────┘
                    │       │             │
                    │       │       ┌──────┴──────┐
                    │       │       │             │
                    │       │       ▼             ▼
                    │       │ ┌─────────────┐ ┌─────────────┐
                    │       │ │   Valid     │ │  Invalid    │
                    │       │ └─────────────┘ └─────────────┘
                    │       │       │             │
                    │       │       ▼             ▼
                    │       │ ┌─────────────┐ ┌─────────────┐
                    │       │ │ Save        │ │ Show error  │
                    │       │ │ review      │ │  messages   │
                    │       │ └─────────────┘ └─────────────┘
                    │       │       │             │
                    │       │       ▼             │
                    │       │ ┌─────────────┐     │
                    │       │ │ Update      │     │
                    │       │ │ restaurant  │     │
                    │       │ │ rating      │     │
                    │       │ └─────────────┘     │
                    │       │       │             │
                    │       │       ▼             │
                    │       │ ┌─────────────┐     │
                    │       │ │ Display     │     │
                    │       │ │ success     │     │
                    │       │ │ message     │     │
                    │       │ └─────────────┘     │
                    │       │       │             │
                    │       │       └─────────────┘
                    │       │             │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 5. Favorite Management Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                FAVORITE MANAGEMENT                                              │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User visits │
                    │ restaurant  │
                    │   page      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │authenticated│
                    │     ?       │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   No        │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Redirect to │ │ Check if    │
            │ login page  │ │ restaurant  │
            └─────────────┘ │ is already  │
                    │       │ favorited   │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ User        │
                    │ logged in?  │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    No       │ │    Yes      │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │    End      │ │ Already     │
            └─────────────┘ │ favorited?  │
                    │       └─────────────┘
                    │             │
                    │       ┌──────┴──────┐
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │    Yes      │ │     No      │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │ User clicks │ │ User clicks │
                    │ │ "Remove     │ │ "Add to     │
                    │ │ Favorite"   │ │ Favorites"  │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │ Remove      │ │ Add         │
                    │ │ from        │ │ to          │
                    │ │ favorites   │ │ favorites   │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       ▼             ▼
                    │ ┌─────────────┐ ┌─────────────┐
                    │ │ Update      │ │ Update      │
                    │ │ UI to show  │ │ UI to show  │
                    │ │ "Add to     │ │ "Remove     │
                    │ │ Favorites"  │ │ Favorite"   │
                    │ └─────────────┘ └─────────────┘
                    │       │             │
                    │       └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 6. Admin Management Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                                ADMIN MANAGEMENT                                                 │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Admin       │
                    │ visits      │
                    │ admin panel │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Admin       │
                    │ enters      │
                    │ credentials │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Validate    │
                    │ credentials │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Valid       │
                    │ credentials?│
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │   Valid     │ │  Invalid    │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Create      │ │ Show error  │
            │ admin       │ │  message    │
            │ session     │ └─────────────┘
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Display     │       │
            │ admin       │       │
            │ dashboard   │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Admin       │       │
            │ selects     │       │
            │ action      │       │
            └─────────────┘       │
                    │             │
                    ▼             │
            ┌─────────────┐       │
            │ Action      │       │
            │ type?       │       │
            └─────────────┘       │
                    │             │
            ┌───────┴─────────────┴───────┐
            │                             │
            ▼                             ▼
    ┌─────────────┐               ┌─────────────┐
    │ Manage      │               │ Manage      │
    │ Restaurants │               │ Users       │
    └─────────────┘               └─────────────┘
            │                             │
            ▼                             ▼
    ┌─────────────┐               ┌─────────────┐
    │ Add/Edit/   │               │ View/Edit/  │
    │ Delete      │               │ Delete      │
    │ Restaurant  │               │ User        │
    └─────────────┘               └─────────────┘
            │                             │
            ▼                             ▼
    ┌─────────────┐               ┌─────────────┐
    │ Update      │               │ Update      │
    │ database    │               │ database    │
    └─────────────┘               └─────────────┘
            │                             │
            └─────────────┬───────────────┘
                          │
                          ▼
                    ┌─────────────┐
                    │ Display     │
                    │ success     │
                    │ message     │
                    └─────────────┘
                          │
                          ▼
                    ┌─────────────┐
                    │ Return to   │
                    │ dashboard   │
                    └─────────────┘
                          │
                          ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## 7. System Error Handling Workflow

```
┌─────────────────────────────────────────────────────────────────────────────────────────────────┐
│                              SYSTEM ERROR HANDLING                                              │
└─────────────────────────────────────────────────────────────────────────────────────────────────┘

                    ┌─────────────┐
                    │    Start    │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ System      │
                    │ error       │
                    │ occurs      │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Log error   │
                    │ details     │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ Error       │
                    │ type?       │
                    └─────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Validation  │ │ System      │
            │   Error     │ │   Error     │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Display     │ │ Display     │
            │ field       │ │ generic     │
            │ specific    │ │ error       │
            │ message     │ │ message     │
            └─────────────┘ └─────────────┘
                    │             │
                    ▼             ▼
            ┌─────────────┐ ┌─────────────┐
            │ Allow user  │ │ Log error   │
            │ to retry    │ │ for admin   │
            │ action      │ │ review      │
            └─────────────┘ └─────────────┘
                    │             │
                    └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │    End      │
                    └─────────────┘
```

---

## Key Decision Points and Business Rules

### Authentication Decisions
- **User Registration**: Email confirmation required before account activation
- **Login Validation**: Credentials validated against encrypted password
- **Session Management**: Automatic session creation on successful login

### Search and Filter Decisions
- **Search Scope**: Searches across name, description, cuisine, and address
- **Location Filter**: Optional GPS-based proximity search
- **Sorting Options**: By rating, price, distance, or newest
- **Pagination**: Results limited to 12 items per page

### Reservation Decisions
- **Authentication Required**: Must be logged in to make reservations
- **Date Validation**: Cannot book in the past
- **Capacity Check**: Party size cannot exceed restaurant capacity
- **Time Validation**: Cannot book past times on current day
- **Confirmation**: Automatic confirmation code generation

### Review Decisions
- **One Review Per User**: Users can only review each restaurant once
- **Authentication Required**: Must be logged in to write reviews
- **Date Validation**: Visit date cannot be in the future
- **Rating Impact**: Reviews automatically update restaurant average rating

### Favorite Decisions
- **Authentication Required**: Must be logged in to manage favorites
- **Unique Constraint**: One favorite entry per user-restaurant pair
- **Toggle Behavior**: Clicking favorite button toggles favorite status

### Admin Decisions
- **Role-Based Access**: Different permissions based on admin role
- **Super Admin**: Can manage users and all restaurants
- **Manager**: Can manage restaurants and reservations
- **Admin**: Can manage restaurants and view reservations

## Error Handling Strategies

### Validation Errors
- **Field-Level**: Show specific error messages for each invalid field
- **Form-Level**: Display general error message for form submission failures
- **User-Friendly**: Convert technical errors to user-understandable messages

### System Errors
- **Graceful Degradation**: Show generic error page for system failures
- **Logging**: Record all errors for admin review
- **Recovery**: Provide options to retry or return to safe state

### Network Errors
- **Timeout Handling**: Graceful handling of slow network requests
- **Retry Logic**: Automatic retry for transient failures
- **Offline Support**: Basic functionality when network is unavailable

## Performance Considerations

### Database Optimization
- **Eager Loading**: Load associated records to prevent N+1 queries
- **Indexing**: Proper indexes on frequently queried fields
- **Pagination**: Limit result sets to improve performance

### Caching Strategy
- **Fragment Caching**: Cache restaurant listings and search results
- **Page Caching**: Cache static content and restaurant pages
- **Asset Optimization**: Compress and optimize images and CSS

### User Experience
- **Progressive Enhancement**: Basic functionality works without JavaScript
- **Loading States**: Show loading indicators for async operations
- **Responsive Design**: Optimized for all device sizes

This comprehensive activity diagram provides a detailed view of all major workflows in the Restaurant Discovery Platform, ensuring stakeholders understand the complete user journey and system behavior.
