# Simple API - Workshop Training Application

A deliberately simple REST API designed for DevOps workshop exercises. Built to be understandable by non-developers while being real enough for meaningful DevOps practice.

## 🎯 Why This API Exists

This API is your "practice patient" throughout the workshop. You'll:
- Containerize it (Module 03)
- Build CI pipelines for it (Module 04)
- Deploy it with Jenkins/Portainer (Module 05)
- Monitor and alert on it (Module 06)
- Use it in your capstone project (Module 07)

## 📋 What It Does

A simple task management API with 4 endpoints:

| Endpoint | Method | What it does |
|----------|--------|--------------|
| `/health` | GET | Returns "ok" if API is running |
| `/tasks` | GET | Returns all tasks |
| `/tasks` | POST | Creates a new task |
| `/tasks/:id` | DELETE | Deletes a task |

That's it. No database, no authentication, no complexity. Just enough to be useful.

## 🚀 Running Locally

### Option 1: Node.js (if installed)
```bash
cd simple-api
npm install
npm start
# API runs on http://localhost:3000
```

### Option 2: Docker (recommended for workshop)
```bash
cd simple-api
docker build -t simple-api .
docker run -p 3000:3000 simple-api
# API runs on http://localhost:3000
```

## 📝 API Usage Examples

### Check Health
```bash
curl http://localhost:3000/health
# Response: {"status":"ok","timestamp":"2024-01-15T10:30:00.000Z"}
```

### List All Tasks
```bash
curl http://localhost:3000/tasks
# Response: [{"id":"1","title":"Learn DevOps","completed":false}]
```

### Create a Task
```bash
curl -X POST http://localhost:3000/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Deploy to production"}'
# Response: {"id":"abc123","title":"Deploy to production","completed":false}
```

### Delete a Task
```bash
curl -X DELETE http://localhost:3000/tasks/abc123
# Response: {"message":"Task deleted"}
```

## 📁 File Structure

```
simple-api/
├── index.js          # Main application (50 lines of code)
├── package.json      # Dependencies
├── Dockerfile        # Container definition
├── .dockerignore     # Files to exclude from container
└── tests/
    └── api.test.js   # Simple tests for CI pipeline
```

## 🔧 Configuration

The API uses environment variables:

| Variable | Default | Description |
|----------|---------|-------------|
| `PORT` | `3000` | Port the API listens on |
| `LOG_LEVEL` | `info` | Logging verbosity |

## 🧪 Running Tests

```bash
npm test
```

Tests verify:
- Health endpoint returns 200
- Tasks can be created
- Tasks can be listed
- Tasks can be deleted

## 📊 Monitoring Endpoints

For Module 06 (Monitoring):

| Endpoint | Purpose |
|----------|---------|
| `/health` | Kubernetes liveness probe |
| `/metrics` | Prometheus-compatible metrics |

## 🎓 Workshop Exercises

### Module 03: Docker
- [ ] Build the Docker image
- [ ] Run the container locally
- [ ] Push to a container registry

### Module 04: GitHub Actions
- [ ] Create a CI workflow that runs tests
- [ ] Add a step to build the Docker image
- [ ] Push image on successful tests

### Module 05: Jenkins/Portainer
- [ ] Create a Jenkinsfile for this API
- [ ] Deploy to Portainer
- [ ] Implement blue-green deployment

### Module 06: Monitoring
- [ ] Add Prometheus scraping
- [ ] Create a Grafana dashboard
- [ ] Set up alerts for response time

## 🔍 Code Walkthrough

The entire API is in `index.js` (~50 lines):

```javascript
// Line 1-10: Import and setup
// Line 11-15: Health endpoint
// Line 16-25: GET /tasks
// Line 26-35: POST /tasks
// Line 36-45: DELETE /tasks/:id
// Line 46-50: Start server
```

Each section is commented to help non-developers understand what's happening.

## 🐛 Intentional Issues (for exercises)

Some versions of this API have intentional issues for troubleshooting practice:
- `buggy-api/` - Contains versions with bugs to fix
- Used in incident response exercises

## 📚 Learning Notes

**Why no database?**
- Keeps focus on DevOps, not application development
- Tasks reset when container restarts (that's fine for exercises)
- Removes "it works on my machine" database issues

**Why Node.js?**
- Simple syntax readable by non-developers
- Fast startup time for container exercises
- Widely used in real-world containerization

**Why these specific endpoints?**
- Health check: Standard for container orchestration
- CRUD operations: Represent real API patterns
- Minimal: Focus on DevOps, not app features
