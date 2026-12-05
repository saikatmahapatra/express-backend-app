const userService = require('./user.service');
const ApiResponse = require('../../utils/ApiResponse');

class UserController {
  async create(req, res) {
    const user = await userService.createUser(req.body);
    return res.status(201).json(new ApiResponse(201, user, 'User created successfully'));
  }

  async getAll(req, res) {
    const result = await userService.getUsers(req.query);
    return res.status(200).json(new ApiResponse(200, result, 'Users fetched successfully'));
  }

  async getById(req, res) {
    const user = await userService.getUserById(req.params.id);
    return res.status(200).json(new ApiResponse(200, user, 'User fetched successfully'));
  }

  async update(req, res) {
    const updatedUser = await userService.updateUser(req.params.id, req.body);
    return res.status(200).json(new ApiResponse(200, updatedUser, 'User updated successfully'));
  }

  async remove(req, res) {
    await userService.deleteUser(req.params.id);
    return res.status(200).json(new ApiResponse(200, null, 'User archived successfully'));
  }
}

module.exports = new UserController();