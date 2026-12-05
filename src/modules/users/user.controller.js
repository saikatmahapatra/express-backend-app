const userService = require('./user.service');
const ApiResponse = require('../../utils/ApiResponse');
const USER_MESSAGES = require('./user.messages');

class UserController {
  async create(req, res) {
    const user = await userService.createUser(req.body);
    return res.status(201).json(new ApiResponse(201, user, USER_MESSAGES.USER_CREATED));
  }

  async getAll(req, res) {
    const result = await userService.getUsers(req.query);
    return res.status(200).json(new ApiResponse(200, result, USER_MESSAGES.USERS_FETCHED));
  }

  async getById(req, res) {
    const user = await userService.getUserById(req.params.id);
    return res.status(200).json(new ApiResponse(200, user, USER_MESSAGES.USER_FETCHED));
  }

  async update(req, res) {
    const updatedUser = await userService.updateUser(req.params.id, req.body);
    return res.status(200).json(new ApiResponse(200, updatedUser, USER_MESSAGES.USER_UPDATED));
  }

  async remove(req, res) {
    await userService.deleteUser(req.params.id);
    return res.status(200).json(new ApiResponse(200, null, USER_MESSAGES.USER_ARCHIVED));
  }
}

module.exports = new UserController();