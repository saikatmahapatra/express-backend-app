const express = require('express');
const userController = require('./user.controller');
const validate = require('../../middlewares/validate.middleware');
const {
  createUserSchema,
  updateUserSchema,
  getUserByIdSchema,
  listUsersSchema,
} = require('./user.schema');

const router = express.Router();

router
  .route('/')
  .get(validate(listUsersSchema), userController.getAll)
  .post(validate(createUserSchema), userController.create);

router
  .route('/:id')
  .get(validate(getUserByIdSchema), userController.getById)
  .patch(validate(updateUserSchema), userController.update)
  .delete(validate(getUserByIdSchema), userController.remove);

module.exports = router;