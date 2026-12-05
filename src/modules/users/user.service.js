const bcrypt = require('bcrypt');
const userRepository = require('./user.repository');
const ApiError = require('../../utils/ApiError');
const USER_MESSAGES = require('./user.messages');

const SALT_ROUNDS = 12;

class UserService {
  async createUser(payload) {
    const existingEmail = await userRepository.findByEmail(payload.user_email);
    if (existingEmail) {
      throw new ApiError(409, USER_MESSAGES.USER_EMAIL_EXISTS);
    }

    if (payload.user_uid) {
      const existingUid = await userRepository.findByUid(payload.user_uid);
      if (existingUid) {
        throw new ApiError(409, `User with UID '${payload.user_uid}' already exists`);
      }
    }

    const hashedPassword = await bcrypt.hash(payload.user_password, SALT_ROUNDS);

    return userRepository.create({
      ...payload,
      user_password: hashedPassword,
    });
  }

  async getUsers({ page = 1, limit = 10, status, search }) {
    const offset = (page - 1) * limit;
    const { users, total } = await userRepository.findAll({ limit, offset, status, search });

    return {
      items: users,
      pagination: {
        total,
        page,
        limit,
        totalPages: Math.ceil(total / limit),
      },
    };
  }

  async getUserById(id) {
    const user = await userRepository.findById(id);
    if (!user) {
      throw new ApiError(404, `User with ID ${id} not found`);
    }
    return user;
  }

  async updateUser(id, payload) {
    const currentUser = await this.getUserById(id);

    if (payload.user_uid && payload.user_uid !== currentUser.user_uid) {
      const existingUid = await userRepository.findByUid(payload.user_uid);
      if (existingUid) {
        throw new ApiError(409, `User with UID '${payload.user_uid}' already exists`);
      }
    }

    return userRepository.update(id, payload);
  }

  async deleteUser(id, updatedBy = null) {
    const user = await this.getUserById(id);

    if (user.user_type === 'S') {
      throw new ApiError(403, 'System-defined users cannot be archived');
    }

    const archived = await userRepository.archive(id, updatedBy);
    if (!archived) {
      throw new ApiError(400, 'User is already archived');
    }

    return true;
  }
}

module.exports = new UserService();