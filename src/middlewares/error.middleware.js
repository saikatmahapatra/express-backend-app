const env = require('../config/env');
const logger = require('../config/logger');

// eslint-disable-next-line no-unused-vars
const errorHandler = (err, req, res, next) => {
  const statusCode = err.statusCode || 500;
  const code = err.code || 'INTERNAL_ERROR';
  const message = err.message || 'Internal Server Error';

  logger.error(`${statusCode} [${code}] - ${message} - ${req.originalUrl} - ${req.method}`);

  res.status(statusCode).json({
    statusCode,
    success: false,
    code,
    message,
    errors: err.errors || [],
    ...(env.NODE_ENV === 'development' && { stack: err.stack }),
  });
};

module.exports = errorHandler;