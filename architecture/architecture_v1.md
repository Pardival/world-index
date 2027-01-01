Navigateur
    │ HTTPS
    ▼
┌─ VPS (Docker Compose) ─────────────┐
│  Reverse proxy                     │
│    ├── /      → Angular (statique) │
│    └── /api   → Spring Boot        │
│                    │               │
│                    ▼               │
│                PostgreSQL          │
└────────────────────────────────────┘

Pas plus complexe au départ rien ne le justifie.