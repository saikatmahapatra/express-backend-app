module.exports = {
  SUCCESS: { code: 'SUCCESS', message: 'Request processed successfully' },
  VALIDATION_FAILED: { code: 'VALIDATION_FAILED', message: 'Validation failed' },
  INTERNAL_ERROR: { code: 'INTERNAL_ERROR', message: 'Internal Server Error' },
  ROUTE_NOT_FOUND: { code: 'ROUTE_NOT_FOUND', message: 'Requested endpoint not found' },
  TOO_MANY_REQUESTS: { code: 'TOO_MANY_REQUESTS', message: 'Too many requests, please try again later' },
  UNAUTHORIZED: { code: 'UNAUTHORIZED', message: 'Authentication required' },
  FORBIDDEN: { code: 'FORBIDDEN', message: 'You do not have permission to perform this action' },
};