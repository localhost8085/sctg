# Supply-chain Trust Graph (SCTG) — MVP Skeleton

Obiettivo: costruire un grafo di fiducia/verificabilità per pacchetti OSS, con punteggi spiegabili e attestazioni.

Avvio rapido (Docker)
1) Prerequisiti: Docker + Docker Compose
2) Avvia:
   docker compose up --build
3) API:
   http://localhost:8000/
   http://localhost:8000/docs

Sviluppo locale (senza Docker)
- Crea un DB Postgres e imposta DATABASE_URL (vedi .env.example)
- Installa dipendenze:
  pip install -r backend/requirements.txt
- Avvia API:
  make local-api

Struttura
- backend/app: API FastAPI
- migrations: migrazioni SQL iniziali (caricate da Postgres in avvio)
- tests: test base
- .github/workflows: CI lint + test

Prossimi passi (Settimana 2–3)
- Collector PyPI
- Scoring v0 + /v1/packages
- Integrazione OSV e spiegazioni punteggio

Licenza: Apache-2.0
