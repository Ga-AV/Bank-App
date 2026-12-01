# bank_app

Bank App Flutter project.

Video: https://drive.google.com/drive/folders/1vPBOObZBbYMdupHiMiOThoDqZgmvqABO?usp=sharing


Credentials for testing:  
username: "test@example.com"  
password: "test123"

Final deliverable by Gabriela A.
__________________________________________________

## New Functionality: Fraud Lock Security Center

This project now includes a **Security Center** feature for suspicious transaction handling.

Main flow:
1. A suspicious transaction is detected.
2. An alert is created for the user.
3. The user can confirm or reject the transaction in the app.
4. If rejected, the card can be locked immediately and a fraud case is created.

Benefits:
- Faster response for fraud events
- Better customer control in-app
- Better traceability for operations and audit

__________________________________________________

## Technical Decision Document

### 1. Architecture Choice: Clean Architecture

The project follows Clean Architecture to separate responsibilities into three layers:

- **Domain Layer**: Business logic (entities, repositories, use cases)
- **Data Layer**: Data sources (API / Firebase / local)
- **Presentation Layer**: UI and state management

Why:
- Improves scalability
- Makes code testable
- Separates UI from business logic

### 2. State Management: Riverpod

Riverpod was chosen as the state management solution.

Why:
- No BuildContext dependency
- Better testability
- Works well with Clean Architecture
- Prevents unnecessary widget rebuilds

### 3. Local/Remote Data

- **SharedPreferences** for simple local cache
- **Firebase (Firestore/Functions/FCM)** for fraud alert workflow

### 4. UI State Design

Feature states are managed with Riverpod `StateNotifier`/providers.

Common states:
- loading
- loaded
- error

Why:
- Prevents inconsistent UI states
- Centralized state handling

### 5. Trade-offs

Prioritized:
- Clean architecture
- Readability
- Maintainability


