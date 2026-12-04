const path = require('path');
const express = require('express');
const helmet = require('helmet');
const cors = require('cors');
const morgan = require('morgan');

const env = require('./config/env');
const logger = require('./config/logger');
const v1Routes = require('./routes/v1');
const apiLimiter = require('./middlewares/rateLimit.middleware');
const errorHandler = require('./middlewares/error.middleware');
const ApiError = require('./utils/ApiError');

const app = express();

// 1. Security Headers & CORS
app.use(helmet());
app.use(
  cors({
    origin: env.CORS_ORIGIN || '*',
    credentials: true,
  })
);

// 2. HTTP Request Logging (piped into Winston in production)
const morganFormat = env.NODE_ENV === 'production' ? 'combined' : 'dev';
app.use(
  morgan(morganFormat, {
    stream: {
      write: (message) => logger.info(message.trim()),
    },
  })
);

// 3. Body Parsers (with payload size limits to prevent memory exhaustion)
app.use(express.json({ limit: '10kb' }));
app.use(express.urlencoded({ extended: true, limit: '10kb' }));

// 4. Health Check Endpoint (for uptime monitors / Docker / Kubernetes)
app.get('/health', (req, res) => {
  res.status(200).json({
    success: true,
    status: 'UP',
    environment: env.NODE_ENV,
    timestamp: new Date().toISOString(),
  });
});

// 5. Primary: Versioned REST APIs (with rate limiting)
app.use('/api/v1', apiLimiter, v1Routes);

// 6. Secondary: Static Web Site (Admin Portal / Frontend Assets)
app.use('/', express.static(path.join(__dirname, '../public')));

// 7. Catch-All 404 Handler for Unknown API Routes
app.use('/api', (req, res, next) => {
  next(new ApiError(404, `Cannot ${req.method} ${req.originalUrl}`));
});

// 8. Centralized Error Handling Middleware (Must be registered last)
app.use(errorHandler);

module.exports = app;