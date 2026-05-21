# RaktSetu Blood Bank Management System - ERD (Entity Relationship Diagram)

## Database Schema Diagram

```mermaid
erDiagram
    ADMINS ||--o{ ADMIN_OTPS : "has"
    ADMINS ||--o{ NOTIFICATIONS : "receives"
    
    DONORS ||--o{ DONATION_HISTORY : "has"
    DONORS ||--o{ NOTIFICATIONS : "receives"
    
    PATIENTS ||--o{ REQUESTS : "makes"
    PATIENTS ||--o{ NOTIFICATIONS : "receives"
    
    HOSPITALS ||--o{ HOSPITAL_REQUESTS : "makes"
    HOSPITALS ||--o{ NOTIFICATIONS : "receives"
    
    STOCK ||--o{ REQUESTS : "fulfills"
    STOCK ||--o{ HOSPITAL_REQUESTS : "fulfills"
    
    ADMINS {
        int admin_id PK
        string username UK
        string email UK
        string password
        datetime last_login_at
        timestamp created_at
        timestamp updated_at
    }
    
    DONORS {
        int donor_id PK
        string name
        int age
        enum gender
        enum blood_group
        string contact UK
        string email UK
        text address
        string city
        string state
        date last_donation_date
        string password
        boolean is_active
        datetime last_login_at
        timestamp created_at
        timestamp updated_at
    }
    
    PATIENTS {
        int patient_id PK
        string name
        string contact UK
        string email UK
        string password
        text address
        string city
        string state
        datetime last_login_at
        timestamp created_at
        timestamp updated_at
    }
    
    HOSPITALS {
        int id PK
        string name
        string city
        string state
        string address
        string email UK
        string phone UK
        timestamp created_at
        timestamp updated_at
    }
    
    REQUESTS {
        int request_id PK
        int patient_id FK
        enum blood_group
        int quantity
        string hospital_name
        enum urgency
        enum status
        text reason
        timestamp request_date
        timestamp updated_at
    }
    
    HOSPITAL_REQUESTS {
        int id PK
        int hospital_id FK
        enum blood_group
        int units
        enum status
        date needed_by
        text notes
        text admin_notes
        timestamp created_at
        datetime decision_at
    }
    
    DONATION_HISTORY {
        int donation_id PK
        int donor_id FK
        date donation_date
        string location
        text notes
        timestamp created_at
    }
    
    ADMIN_OTPS {
        int otp_id PK
        int admin_id FK
        string otp_hash
        datetime expires_at
        boolean used
        datetime used_at
        timestamp created_at
    }
    
    STOCK {
        enum blood_group PK
        int units_available
        timestamp last_updated
    }
    
    CAMPS {
        int id PK
        string camp_name
        date date
        time start_time
        time end_time
        string location
        string organizer
        text description
        timestamp created_at
        timestamp updated_at
    }
    
    NOTIFICATIONS {
        int id PK
        enum recipient_type
        int recipient_id
        string title
        text message
        json metadata
        boolean is_read
        timestamp created_at
    }
```

## Entity Relationships

### Primary Relationships:
1. **ADMINS** → **ADMIN_OTPS**: One-to-Many (Admin can have multiple OTPs)
2. **DONORS** → **DONATION_HISTORY**: One-to-Many (Donor can have multiple donation records)
3. **PATIENTS** → **REQUESTS**: One-to-Many (Patient can make multiple blood requests)
4. **HOSPITALS** → **HOSPITAL_REQUESTS**: One-to-Many (Hospital can make multiple requests)
5. **STOCK** → **REQUESTS**: One-to-Many (Stock can fulfill multiple patient requests)
6. **STOCK** → **HOSPITAL_REQUESTS**: One-to-Many (Stock can fulfill multiple hospital requests)
7. **NOTIFICATIONS**: Polymorphic relationship (can belong to Admin, Donor, Patient, or Hospital)

## Key Constraints:
- **Unique Constraints**: username, email, contact fields
- **Foreign Keys**: All FK relationships use CASCADE DELETE
- **Enums**: Blood groups, genders, statuses, urgency levels
- **Timestamps**: Auto-managed created_at and updated_at fields

