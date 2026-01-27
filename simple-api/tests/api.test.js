/**
 * Simple API Tests
 * 
 * These tests verify the API works correctly.
 * Used in CI pipelines (GitHub Actions, Jenkins) to catch bugs
 * before they reach production.
 */

const request = require('supertest');
const app = require('../index');

describe('Simple API', () => {
    
    // ============================================
    // Health Check Tests
    // ============================================
    describe('GET /health', () => {
        it('should return status ok', async () => {
            const response = await request(app)
                .get('/health')
                .expect(200);
            
            expect(response.body.status).toBe('ok');
            expect(response.body.timestamp).toBeDefined();
        });
    });

    // ============================================
    // Metrics Endpoint Tests
    // ============================================
    describe('GET /metrics', () => {
        it('should return Prometheus metrics', async () => {
            const response = await request(app)
                .get('/metrics')
                .expect(200);
            
            expect(response.text).toContain('simple_api_requests_total');
            expect(response.text).toContain('simple_api_tasks_current');
        });
    });

    // ============================================
    // Task CRUD Tests
    // ============================================
    describe('Tasks API', () => {
        
        it('GET /tasks should return array of tasks', async () => {
            const response = await request(app)
                .get('/tasks')
                .expect(200);
            
            expect(Array.isArray(response.body)).toBe(true);
        });

        it('POST /tasks should create a new task', async () => {
            const newTask = { title: 'Test task from CI' };
            
            const response = await request(app)
                .post('/tasks')
                .send(newTask)
                .expect(201);
            
            expect(response.body.title).toBe('Test task from CI');
            expect(response.body.id).toBeDefined();
            expect(response.body.completed).toBe(false);
        });

        it('POST /tasks without title should return error', async () => {
            const response = await request(app)
                .post('/tasks')
                .send({})
                .expect(400);
            
            expect(response.body.error).toBe('Title is required');
        });

        it('DELETE /tasks/:id should remove the task', async () => {
            // First, create a task
            const createResponse = await request(app)
                .post('/tasks')
                .send({ title: 'Task to delete' })
                .expect(201);
            
            const taskId = createResponse.body.id;
            
            // Then delete it
            const deleteResponse = await request(app)
                .delete(`/tasks/${taskId}`)
                .expect(200);
            
            expect(deleteResponse.body.message).toBe('Task deleted');
        });

        it('DELETE /tasks/:id with invalid id should return 404', async () => {
            const response = await request(app)
                .delete('/tasks/nonexistent-id')
                .expect(404);
            
            expect(response.body.error).toBe('Task not found');
        });

        it('GET /tasks/:id should return single task', async () => {
            // First, create a task
            const createResponse = await request(app)
                .post('/tasks')
                .send({ title: 'Specific task' })
                .expect(201);
            
            const taskId = createResponse.body.id;
            
            // Then fetch it
            const response = await request(app)
                .get(`/tasks/${taskId}`)
                .expect(200);
            
            expect(response.body.title).toBe('Specific task');
        });

        it('PATCH /tasks/:id should update task', async () => {
            // First, create a task
            const createResponse = await request(app)
                .post('/tasks')
                .send({ title: 'Task to update' })
                .expect(201);
            
            const taskId = createResponse.body.id;
            
            // Then update it
            const response = await request(app)
                .patch(`/tasks/${taskId}`)
                .send({ completed: true })
                .expect(200);
            
            expect(response.body.completed).toBe(true);
        });
    });

    // ============================================
    // Error Handling Tests
    // ============================================
    describe('Error Handling', () => {
        
        it('should return 404 for unknown endpoints', async () => {
            const response = await request(app)
                .get('/unknown-endpoint')
                .expect(404);
            
            expect(response.body.error).toBe('Endpoint not found');
            expect(response.body.availableEndpoints).toBeDefined();
        });
    });
});
