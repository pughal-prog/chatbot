const request = require('supertest');
const app = require('../server');

describe('Health Check', () => {
  it('GET /health should return OK', async () => {
    const res = await request(app).get('/health');
    expect(res.statusCode).toBe(200);
    expect(res.body.status).toBe('OK');
  });
});

describe('Chat API', () => {
  it('POST /api/chat/message without message should return 400', async () => {
    const res = await request(app).post('/api/chat/message').send({});
    expect(res.statusCode).toBe(400);
  });
});
