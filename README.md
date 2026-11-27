# Outpatient Appointment Slots API - DevOps Deployment

Comprehensive DevOps deployment pipeline and operational incident recovery for the Outpatient Appointment Slots API (Set B).

---

## 1. Prerequisites
- Python 3.10+
- Docker & Docker Compose
- Git
- Kubectl & Kubernetes cluster (Docker Desktop / Minikube / Kind)

---

## 2. Linux Log Analysis (Task 1)
Analyze HTTP request patterns, error codes, and routes from log files:
```bash
chmod +x scripts/analyze_logs.sh
./scripts/analyze_logs.sh logs/access.log
```
**Results:**
- Total requests: 24
- HTTP 4xx: 4
- HTTP 5xx: 2 (5xx rate: 8.33%)
- Top routes: `/healthz` (8), `/api/slots?department=orthopedics` (7), `/readyz` (5)

---

## 3. Docker & Docker Compose (Task 2)
### Build and run service:
```bash
docker compose up --build -d
```
### Verify endpoints:
```bash
curl -i http://127.0.0.1:8080/healthz
curl -i http://127.0.0.1:8080/readyz
curl -i "http://127.0.0.1:8080/api/slots?department=orthopedics"
curl -i http://127.0.0.1:8080/info
```
### Teardown:
```bash
docker compose down
```

---

## 4. CI/CD Pipeline (Task 3)
Configured via `.github/workflows/ci.yml`:
- Triggered on push and pull requests with least-privilege `contents: read`.
- **Stage 1 (test)**: Runs syntax verification (`py_compile`) and unit tests (`unittest`).
- **Stage 2 (build)**: Docker build only executes upon passing tests, tagged with commit SHA `appointment-slots:${{ github.sha }}`.


## 7. Evidence Directory
All sanitized command outputs and proof of verification are archived in `evidence/`:
- `evidence/task1_linux_log_analysis.txt`
- `evidence/task2_docker_compose.txt`
- `evidence/task3_ci_cd.txt`
- `evidence/task4_kubernetes.txt`
- `evidence/task6_monitoring_security.txt`