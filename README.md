# Micro Voting App — DevOps Assignment

This is a course assignment from my DevOps with AWS training at PSUT.
The application source code was provided. My work was the full containerization
and deployment automation of the system using Docker.

## What I Built

- Dockerfile for each of the 4 services
- docker-compose.yml to orchestrate the entire stack
- deploy.sh to automate the build and deployment process
- .gitignore for clean version control

## Architecture

![Architecture](./architecture.png)

The system consists of 4 microservices:

- **Frontend** (React/Vite) — UI where users cast votes, runs on port 3000
- **Vote Service** (FastAPI) — receives votes and pushes them to a Redis queue, runs on port 8000
- **Worker** (Python) — pulls votes from Redis and saves them to PostgreSQL
- **Result Service** (Flask) — queries PostgreSQL and serves live results to the frontend, runs on port 5000

## Technologies Used

- Docker & Docker Compose
- FastAPI, Flask, React/Vite
- Redis (message queue)
- PostgreSQL (persistent storage)
- Bash scripting

## How to Run

Make sure Docker is installed, then:

```bash
./deploy.sh
```

The script will:
1. Check that Docker is installed
2. Build all images
3. Start all services in detached mode
4. Print container status

Once running, open http://localhost:3000 in your browser.

## Services

| Service        | URL                    |
|----------------|------------------------|
| Frontend       | http://localhost:3000  |
| Vote Service   | http://localhost:8000  |
| Result Service | http://localhost:5000  |
