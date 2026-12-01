# Smart Fraud Response Feature Plan

## Context
This project adds a realistic banking feature to a Flutter app using Clean Architecture, SOLID principles, Riverpod, Firebase, responsive UI, and tests.

## Problem to Solve
Suspicious transactions are often handled too late and mostly through manual operations (calls, tickets, analyst review). This increases fraud losses, operating costs, and customer frustration.

## Feature Goal
Allow users to confirm or deny suspicious transactions from the app. If denied, temporarily lock the card immediately and create a fraud case for operations follow-up.

## Business Value
- **Time saving:** Immediate customer response and card lock.
- **Cost reduction:** Fewer fraud-related support calls.
- **Error reduction:** Standardized and auditable workflow.
- **Service quality improvement:** Faster and clearer customer control.
- **Risk reduction:** Lower fraud exposure window.

## Bank Areas Involved
- **Fraud/Risk Management**: owns suspicious-transaction rules and thresholds.
- **Cards Operations**: handles lock/unlock lifecycle and replacement flow.
- **Customer Service**: supports escalations and manual verification.
- **Compliance/Audit**: validates traceability and controls.
- **Technology (Mobile + Backend)**: delivers app behavior and data integrations.

## Actors and Responsibilities
- **Customer**: confirms or denies suspicious transaction.
- **Fraud Analyst**: reviews denied alerts and confirms fraud status.
- **Operations Agent**: validates lock/reissue process when required.
- **Product Owner**: defines scope, KPI targets, and priorities.
- **Engineering Team**: implements and verifies quality/performance.

## Process (MVP)
1. A transaction is evaluated by fraud rules.
2. If suspicious, an alert record is created and notification is sent.
3. User chooses: `It was me` or `It wasn't me`.
4. If `It wasn't me`:
   - card status changes to `locked`,
   - fraud case is created,
   - support/fraud queue is notified.
5. User sees updated case status in the app.

## Scope
### In Scope
- Suspicious transaction alert center.
- Alert detail and response actions.
- Instant temporary card lock on deny.
- Fraud case creation and status tracking.
- Audit logging for key events.

### Out of Scope (MVP)
- Advanced ML fraud scoring.
- Chargeback orchestration with payment networks.
- Full back-office dashboards.

## Architecture Contract (Clean + SOLID)
### Data Layer
- Datasources:
  - Firebase Firestore datasource.
  - Optional local cache datasource.
- Models:
  - Alert model, card model, case model.
- Repository impl:
  - Maps models to entities and handles failures.

### Domain Layer
- Entities:
  - `FraudAlert`, `CardSecurityStatus`, `FraudCase`.
- Repository contract:
  - Read alerts, respond to alert, lock card, create case.
- Use cases:
  - `GetFraudAlerts`, `ConfirmTransaction`, `DenyTransactionAndLockCard`, `GetFraudCaseStatus`.

### Presentation Layer
- Riverpod providers and immutable state.
- Views: Security center list + detail action flow.
- Responsive and localization-ready widgets.

## Non-Functional Requirements
- Riverpod state management.
- Responsive UI.
- Firebase integration with efficient reads/writes.
- Unit and widget tests.
- Performance optimization (rendering, caching, network consumption).
- Every key design decision documented.

## Performance Strategy
- Render optimization: split widgets, `const` constructors, selective rebuilds.
- Data optimization: request-only needed fields and paginated reads.
- Cache strategy: local cache for alert list and card status.
- Async handling: optimistic updates with rollback on failure.

## Security and Audit
- Store minimal personal data.
- Log critical events: response action, card lock action, case creation.
- Preserve timestamps and actor metadata for compliance reviews.

## KPIs
- Average time from alert creation to user action.
- Percentage of alerts resolved in-app.
- Estimated fraud amount prevented.
- Reduction in fraud-related support contacts.
- False-positive rate.

## Risks and Mitigations
- **False positives** → tune rules and add analyst override process.
- **Notification delivery issues** → fallback in-app alert center.
- **Data inconsistency** → transaction-like repository workflow and retries.
- **User confusion** → clear microcopy and confirmation states.

## Definition of Done
- Feature implemented across data/domain/presentation.
- Tests pass locally and in CI.
- Performance checklist completed.
- Decision log updated with rationale and tradeoffs.
- Demo script prepared with KPI story.
