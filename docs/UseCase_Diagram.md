# RaktSetu Blood Bank Management System - Use Case Diagram

## System Use Cases

```mermaid
graph TB
    subgraph "Admin Use Cases"
        A1[Admin Login]
        A2[Manage Donors]
        A3[Manage Patients]
        A4[Manage Stock]
        A5[Approve/Reject Requests]
        A6[Manage Camps]
        A7[View Dashboard Stats]
        A8[Manage Hospital Requests]
        A9[View Notifications]
        A10[Password Reset]
    end
    
    subgraph "Donor Use Cases"
        D1[Donor Register]
        D2[Donor Login]
        D3[View Dashboard]
        D4[View Donation History]
        D5[View Upcoming Camps]
        D6[Search Blood Availability]
        D7[Update Profile]
    end
    
    subgraph "Patient Use Cases"
        P1[Patient Register]
        P2[Patient Login]
        P3[View Dashboard]
        P4[Request Blood]
        P5[View Request Status]
        P6[Search Blood Availability]
        P7[View Camps]
    end
    
    subgraph "Hospital Use Cases"
        H1[Create Hospital Request]
        H2[View Request Status]
        H3[View Notifications]
    end
    
    subgraph "Public Use Cases"
        PU1[View Home Page]
        PU2[Search Blood Stock]
        PU3[View Upcoming Camps]
        PU4[View Past Camps]
        PU5[View About/FAQ]
        PU6[Contact Information]
    end
    
    Admin --> A1
    Admin --> A2
    Admin --> A3
    Admin --> A4
    Admin --> A5
    Admin --> A6
    Admin --> A7
    Admin --> A8
    Admin --> A9
    Admin --> A10
    
    Donor --> D1
    Donor --> D2
    Donor --> D3
    Donor --> D4
    Donor --> D5
    Donor --> D6
    Donor --> D7
    
    Patient --> P1
    Patient --> P2
    Patient --> P3
    Patient --> P4
    Patient --> P5
    Patient --> P6
    Patient --> P7
    
    Hospital --> H1
    Hospital --> H2
    Hospital --> H3
    
    Public --> PU1
    Public --> PU2
    Public --> PU3
    Public --> PU4
    Public --> PU5
    Public --> PU6
```

## Detailed Use Case Descriptions

### Admin Use Cases

1. **Admin Login**
   - Admin authenticates with username/email and password
   - System validates credentials and issues JWT token
   - Admin gains access to admin dashboard

2. **Manage Donors**
   - View all registered donors
   - Search and filter donors by blood group, city, status
   - Activate/Deactivate donor accounts
   - View donor donation history

3. **Manage Patients**
   - View all registered patients
   - Search patients by name, email, contact
   - View patient blood request history

4. **Manage Stock**
   - View current blood stock levels for all blood groups
   - Add units to stock
   - Deduct units from stock
   - Set stock levels
   - Receive low stock alerts

5. **Approve/Reject Requests**
   - View pending patient blood requests
   - Approve requests (automatically deducts from stock)
   - Reject requests with admin notes
   - View request history

6. **Manage Camps**
   - Create new blood donation camps
   - Update camp details
   - Delete camps
   - View all camps (upcoming, past, today)

7. **View Dashboard Stats**
   - Total donors count
   - Total patients count
   - Total hospitals count
   - Pending requests count
   - Stock levels with low stock alerts
   - Upcoming camps preview

8. **Manage Hospital Requests**
   - View hospital blood requests
   - Approve/Reject hospital requests
   - Add admin notes to requests
   - Automatically deduct stock on approval

9. **View Notifications**
   - Receive notifications for low stock
   - Receive notifications for new requests
   - Mark notifications as read

10. **Password Reset**
    - Request OTP via email
    - Verify OTP
    - Reset password

### Donor Use Cases

1. **Donor Register**
   - Fill registration form with personal details
   - Provide blood group, contact, address
   - Set password
   - System creates donor account

2. **Donor Login**
   - Authenticate with email and password
   - Access donor dashboard

3. **View Dashboard**
   - View personal information
   - View last donation date
   - View eligibility status (90-day rule)
   - View upcoming camps

4. **View Donation History**
   - See all past donations
   - View donation dates and locations

5. **View Upcoming Camps**
   - Browse upcoming blood donation camps
   - Filter by date, location
   - Search camps

6. **Search Blood Availability**
   - Check available blood groups in stock
   - Filter by blood group

7. **Update Profile**
   - Update personal information
   - Change password

### Patient Use Cases

1. **Patient Register**
   - Fill registration form
   - Provide contact and address details
   - Set password
   - System creates patient account

2. **Patient Login**
   - Authenticate with email and password
   - Access patient dashboard

3. **View Dashboard**
   - View personal information
   - View pending/approved requests
   - View notifications

4. **Request Blood**
   - Create blood request
   - Specify blood group and quantity
   - Provide hospital name and urgency level
   - Add reason for request

5. **View Request Status**
   - Track request status (Pending/Approved/Rejected)
   - View request history

6. **Search Blood Availability**
   - Check available blood groups
   - Filter by blood group

7. **View Camps**
   - Browse upcoming and past camps
   - Search and filter camps

### Hospital Use Cases

1. **Create Hospital Request**
   - Submit blood request (auto-creates hospital if new)
   - Specify blood group, units needed
   - Add notes and needed-by date

2. **View Request Status**
   - Track hospital request status
   - View admin notes

3. **View Notifications**
   - Receive notifications when request is approved/rejected

### Public Use Cases

1. **View Home Page**
   - Access landing page
   - View system information

2. **Search Blood Stock**
   - Public access to check blood availability
   - Filter by blood group

3. **View Upcoming Camps**
   - Browse public camp listings
   - Filter and search camps

4. **View Past Camps**
   - Browse completed camps archive

5. **View About/FAQ**
   - Access information pages
   - View frequently asked questions

6. **Contact Information**
   - View contact details
   - Access support information

## System Boundaries

- **Authentication System**: Handles all login/register operations
- **Blood Stock Management**: Manages inventory and stock operations
- **Request Management**: Processes patient and hospital requests
- **Camp Management**: Manages blood donation camps
- **Notification System**: Sends alerts and notifications
- **Dashboard System**: Provides analytics and statistics

