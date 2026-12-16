# QueueWise — Smart Campus Queue Management System

> **Skip the waiting. Know your place.**

QueueWise is a full-stack campus queue management platform built with **Flutter** (mobile & web), **Serverpod 4**, and **PostgreSQL**. Students generate digital queue tokens with live position tracking and scannable QR passes, while department staff and campus admins manage queues and view analytics in real time.

## Key Features

- **Student Experience:** Email/password authentication, campus department directory with live queue counts and wait estimates, atomic digital token generation (`L001`, `L002`, ...), real-time queue position updates via Serverpod streaming, scannable QR pass, 30-minute appointment slot booking & check-in, ticket cancellation, visit history, and 1–5 star feedback.
- **Public Lobby Display:** Live "Now Serving" and "Called" kiosk board accessible without sign-in.
- **Staff Dashboard:** Role-protected department controls to call the next token, start serving, mark completed/skipped, pause/resume queues with announcement banners, and verify student QR/token codes.
- **Admin & Analytics:** Daily campus KPIs, per-department wait/completion/rating breakdowns, department & `QueueSettings` configuration, and user role/department assignment.

## Architecture

- `queuewise_server/` — Serverpod 4.2.0 backend, `.spy.yaml` database models, migrations, endpoints (`department`, `queue`, `staff`, `admin`, `profile`), real-time pub/sub stream (`queue.watchUpdates`), and startup seeder.
- `queuewise_client/` — Generated type-safe Dart client.
- `queuewise_flutter/` — Responsive Flutter mobile and web interface.

## Getting Started

1. **Start Serverpod & PostgreSQL:**
   ```bash
   cd queuewise
   serverpod start
   ```
2. **Access the app:**
   - Web app: `http://localhost:8182`
   - API server: `http://localhost:8180`
   - Or run Flutter natively: `cd queuewise_flutter && flutter run`

3. **Run backend integration tests:**
   ```bash
   cd queuewise_server
   dart test
   ```

## Seeded Demo Accounts (Development)

All seeded demo accounts use password `Password123!`:
- **Student:** `student@campus.edu`
- **Staff:** `staff@campus.edu`
- **Admin:** `admin@campus.edu`
