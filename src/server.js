const app = require('./app');
const env = require('./config/env');
const pool = require('./config/db');
const logger = require('./config/logger');

const PORT = env.PORT || 3000;
let server;

async function startServer() {
  // 1. Check MySQL connection (non-blocking during local dev if DB is offline)
  try {
    const connection = await pool.getConnection();
    logger.info('MySQL database connection pool established successfully.');
    connection.release();
  } catch (dbError) {
    logger.warn(`MySQL not connected yet (${dbError.message}). Starting server without active DB...`);
  }

  // 2. Start HTTP Server
  server = app.listen(PORT, () => {
    logger.info(`Server running in ${env.NODE_ENV} mode on http://localhost:${PORT}`);
    logger.info(`REST APIs available at http://localhost:${PORT}/api/v1`);
    logger.info(`Static web site served at http://localhost:${PORT}/`);
  });
}

// Graceful Shutdown Handler (Docker, PM2, Ctrl+C)
async function shutdown(signal) {
  logger.info(`${signal} received. Starting graceful shutdown...`);

  if (server) {
    server.close(async () => {
      logger.info('HTTP server closed.');
      try {
        await pool.end();
        logger.info('MySQL connection pool closed.');
        process.exit(0);
      } catch (err) {
        logger.error('Error closing MySQL connection pool:', err);
        process.exit(1);
      }
    });
  } else {
    process.exit(0);
  }
}

// OS Termination Signals
process.on('SIGTERM', () => shutdown('SIGTERM'));
process.on('SIGINT', () => shutdown('SIGINT'));

// Catch Unhandled Promise Rejections & Uncaught Exceptions
process.on('unhandledRejection', (reason) => {
  logger.error('Unhandled Rejection:', reason);
  shutdown('UNHANDLED_REJECTION');
});

process.on('uncaughtException', (error) => {
  logger.error('Uncaught Exception:', error);
  shutdown('UNCAUGHT_EXCEPTION');
});

startServer();