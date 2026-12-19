# Green Campus — Serverpod Migration

A mobile and web application built on **Serverpod (Backend & Database)** and **Flutter**, migrated from the original React/Firebase implementation. The app turns waste segregation and shared travel into verified, rewarded, measurable action.

## Features & Parity
- **Google / Email Sign-in** with Serverpod Auth and admin list (`sathwikabojanapally@gmail.com`).
- **First-run Onboarding** — department and year selection before app opens.
- **Home Dashboard** — live campus estimated impact counter ("Campus estimated impact"), personal card, quick actions, top students leaderboard.
- **Scan Wizard** — photo capture, server-side AI classification via Gemini API with retry and manual picker fallback, second proof photo in bin, one-claim-per-photo (SHA-256 hash uniqueness), 5 points per waste scan with potential methane avoided for wet waste (0.11 kg CO2e).
- **Carpool** — post/find rides across Hyderabad localities, Haversine distance and CO2 calculation (0.113 kg/km/rider), 10 points per kg credited (min 5).
- **Rewards** — spendable points balance, sample perks, secure `GC-XXXX-XXXX` redemption codes, admin mark-as-used, student hide used codes.
- **Admin Dashboard** — recent submissions with proof links and flag action with full reversal, reward code search and mark-as-used.

---

## Secrets & Environment Variables

| Name | Where | Purpose | Where to get it |
|------|-------|---------|-----------------|
| `GEMINI_API_KEY` | Server Environment / Passwords | AI Waste classification | Google AI Studio (Free) |
| `IMGBB_API_KEY` (optional) | Server Environment | External proof photo hosting | https://api.imgbb.com (Free) |

---

## How to Run Locally

1. **Start Serverpod Server**:
   ```bash
   cd green_campus/green_campus_server
   serverpod start
   ```
2. **Run Flutter App**:
   ```bash
   cd green_campus/green_campus_flutter
   flutter run -d chrome
   ```

---

## Deployment (Serverpod Cloud)

1. Authenticate with Serverpod Cloud CLI:
   ```bash
   serverpod cloud auth login
   ```
2. Launch and deploy project:
   ```bash
   serverpod cloud launch
   ```
   *(Uses trial credits, approx $5).*
