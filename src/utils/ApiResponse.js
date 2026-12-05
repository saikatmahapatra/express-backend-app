class ApiResponse {
  constructor(statusCode, data, msgObj = { code: 'SUCCESS', message: 'Success' }) {
    this.statusCode = statusCode;
    this.success = statusCode < 400;
    this.code = msgObj.code || 'SUCCESS';
    this.message = msgObj.message || 'Success';
    this.data = data;
  }
}

module.exports = ApiResponse;