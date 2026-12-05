class ApiError extends Error {
  constructor(statusCode, msgObj, errors = [], stack = '') {
    const isObj = typeof msgObj === 'object' && msgObj !== null;
    const message = isObj ? msgObj.message : msgObj;
    const code = isObj ? msgObj.code : 'INTERNAL_ERROR';

    super(message);
    this.statusCode = statusCode;
    this.code = code;
    this.success = false;
    this.errors = errors;

    if (stack) {
      this.stack = stack;
    } else {
      Error.captureStackTrace(this, this.constructor);
    }
  }
}

module.exports = ApiError;