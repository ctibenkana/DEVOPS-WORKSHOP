/**
 * Simple API - DevOps Workshop Training Application
 * 
 * This is a deliberately simple REST API for DevOps practice.
 * It's designed to be understandable by non-developers.
 * 
 * What this file does:
 * 1. Creates a web server that listens for requests
 * 2. Stores tasks in memory (they disappear when server restarts)
 * 3. Provides 4 endpoints: health, list tasks, create task, delete task
 */

// ============================================
// SETUP: Load required libraries
// ============================================
const express = require('express');  // Web framework
const { v4: uuidv4 } = require('uuid');  // Generate unique IDs

// Create the application
const app = express();
const PORT = process.env.PORT || 3000;
const LOG_LEVEL = process.env.LOG_LEVEL || 'info';

// Tell Express to understand JSON in request bodies
app.use(express.json());

// ============================================
// DATA: In-memory task storage
// ============================================
// Tasks are stored here. They disappear when server restarts.
// For a workshop, this is perfect - no database setup needed!
let tasks = [
    { id: '1', title: 'Learn DevOps', completed: false, createdAt: new Date().toISOString() },
    { id: '2', title: 'Build a Docker container', completed: false, createdAt: new Date().toISOString() }
];

// Track metrics for monitoring (Module 06)
let metrics = {
    requestCount: 0,
    taskCreatedCount: 0,
    taskDeletedCount: 0,
    startTime: new Date()
};

// ============================================
// MIDDLEWARE: Log every request
// ============================================
app.use((req, res, next) => {
    metrics.requestCount++;
    if (LOG_LEVEL === 'debug') {
        console.log(`[${new Date().toISOString()}] ${req.method} ${req.path}`);
    }
    next();
});

// ============================================
// ENDPOINT: Health Check
// ============================================
// Used by: Kubernetes, load balancers, monitoring systems
// Returns: "ok" if the server is running
app.get('/health', (req, res) => {
    res.json({
        status: 'ok',
        timestamp: new Date().toISOString(),
        uptime: Math.floor((new Date() - metrics.startTime) / 1000) + ' seconds'
    });
});

// ============================================
// ENDPOINT: Metrics (for Prometheus)
// ============================================
// Used by: Prometheus monitoring (Module 06)
// Returns: Metrics in Prometheus format
app.get('/metrics', (req, res) => {
    const uptime = Math.floor((new Date() - metrics.startTime) / 1000);
    const metricsOutput = `
# HELP simple_api_requests_total Total number of requests
# TYPE simple_api_requests_total counter
simple_api_requests_total ${metrics.requestCount}

# HELP simple_api_tasks_created_total Total tasks created
# TYPE simple_api_tasks_created_total counter
simple_api_tasks_created_total ${metrics.taskCreatedCount}

# HELP simple_api_tasks_deleted_total Total tasks deleted
# TYPE simple_api_tasks_deleted_total counter
simple_api_tasks_deleted_total ${metrics.taskDeletedCount}

# HELP simple_api_tasks_current Current number of tasks
# TYPE simple_api_tasks_current gauge
simple_api_tasks_current ${tasks.length}

# HELP simple_api_uptime_seconds Server uptime in seconds
# TYPE simple_api_uptime_seconds gauge
simple_api_uptime_seconds ${uptime}
`.trim();
    
    res.set('Content-Type', 'text/plain');
    res.send(metricsOutput);
});

// ============================================
// ENDPOINT: List All Tasks
// ============================================
// Used by: Frontend apps, testing
// Returns: Array of all tasks
app.get('/tasks', (req, res) => {
    res.json(tasks);
});

// ============================================
// ENDPOINT: Get Single Task
// ============================================
app.get('/tasks/:id', (req, res) => {
    const task = tasks.find(t => t.id === req.params.id);
    if (!task) {
        return res.status(404).json({ error: 'Task not found' });
    }
    res.json(task);
});

// ============================================
// ENDPOINT: Create a Task
// ============================================
// Used by: Adding new tasks
// Expects: { "title": "Task name" }
// Returns: The created task with generated ID
app.post('/tasks', (req, res) => {
    // Check if title was provided
    if (!req.body.title) {
        return res.status(400).json({ 
            error: 'Title is required',
            hint: 'Send JSON like: {"title": "Your task"}'
        });
    }
    
    // Create new task with unique ID
    const newTask = {
        id: uuidv4(),
        title: req.body.title,
        completed: false,
        createdAt: new Date().toISOString()
    };
    
    // Add to our in-memory storage
    tasks.push(newTask);
    metrics.taskCreatedCount++;
    
    console.log(`[INFO] Task created: ${newTask.id} - "${newTask.title}"`);
    
    // Return the created task
    res.status(201).json(newTask);
});

// ============================================
// ENDPOINT: Update Task Status
// ============================================
app.patch('/tasks/:id', (req, res) => {
    const taskIndex = tasks.findIndex(t => t.id === req.params.id);
    if (taskIndex === -1) {
        return res.status(404).json({ error: 'Task not found' });
    }
    
    // Update allowed fields
    if (req.body.title !== undefined) {
        tasks[taskIndex].title = req.body.title;
    }
    if (req.body.completed !== undefined) {
        tasks[taskIndex].completed = req.body.completed;
    }
    
    console.log(`[INFO] Task updated: ${tasks[taskIndex].id}`);
    res.json(tasks[taskIndex]);
});

// ============================================
// ENDPOINT: Delete a Task
// ============================================
// Used by: Removing completed tasks
// Returns: Confirmation message
app.delete('/tasks/:id', (req, res) => {
    const taskIndex = tasks.findIndex(t => t.id === req.params.id);
    
    if (taskIndex === -1) {
        return res.status(404).json({ error: 'Task not found' });
    }
    
    // Remove the task
    const deleted = tasks.splice(taskIndex, 1)[0];
    metrics.taskDeletedCount++;
    
    console.log(`[INFO] Task deleted: ${deleted.id} - "${deleted.title}"`);
    
    res.json({ message: 'Task deleted', deleted: deleted });
});

// ============================================
// ERROR HANDLING
// ============================================
// Catch any errors and return a helpful message
app.use((err, req, res, next) => {
    console.error(`[ERROR] ${err.message}`);
    res.status(500).json({ 
        error: 'Something went wrong',
        message: err.message 
    });
});

// Handle 404 for unknown routes
app.use((req, res) => {
    res.status(404).json({
        error: 'Endpoint not found',
        availableEndpoints: [
            'GET /health',
            'GET /metrics',
            'GET /tasks',
            'GET /tasks/:id',
            'POST /tasks',
            'PATCH /tasks/:id',
            'DELETE /tasks/:id'
        ]
    });
});

// ============================================
// START SERVER
// ============================================
app.listen(PORT, () => {
    console.log('========================================');
    console.log('  Simple API - DevOps Workshop');
    console.log('========================================');
    console.log(`  Server running on port ${PORT}`);
    console.log(`  Health check: http://localhost:${PORT}/health`);
    console.log(`  API docs: http://localhost:${PORT}/`);
    console.log('========================================');
});

// Export for testing
module.exports = app;
