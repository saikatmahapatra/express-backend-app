const { z } = require('zod');

const userIdParam = z.object({
  id: z.coerce.number().int().positive('User ID must be a positive integer'),
});

const createUserSchema = z.object({
  body: z.object({
    user_email: z.string().trim().email('Invalid email format').max(254),
    user_password: z.string().min(8, 'Password must be at least 8 characters').max(72),
    user_full_name: z.string().trim().max(32).optional().nullable(),
    user_role: z.number().int().min(0).max(99).optional().nullable(),
    user_type: z.enum(['S', 'U']).default('U'),
    user_uid: z.string().trim().max(10).optional().nullable(),
    user_phone: z.string().trim().max(15).optional().nullable(),
    user_created_by: z.number().int().positive().optional().nullable(),
    user_status: z.enum(['Y', 'N', 'A']).default('N'),
  }),
  query: z.object({}).optional(),
  params: z.object({}).optional(),
});

const updateUserSchema = z.object({
  params: userIdParam,
  body: z
    .object({
      user_full_name: z.string().trim().max(32).optional().nullable(),
      user_role: z.number().int().min(0).max(99).optional().nullable(),
      user_type: z.enum(['S', 'U']).optional(),
      user_uid: z.string().trim().max(10).optional().nullable(),
      user_phone: z.string().trim().max(15).optional().nullable(),
      user_status: z.enum(['Y', 'N', 'A']).optional(),
      user_status_updated_by: z.number().int().positive().optional().nullable(),
    })
    .refine((data) => Object.keys(data).length > 0, {
      message: 'At least one field must be provided for update',
    }),
  query: z.object({}).optional(),
});

const getUserByIdSchema = z.object({
  params: userIdParam,
  body: z.object({}).optional(),
  query: z.object({}).optional(),
});

const listUsersSchema = z.object({
  query: z.object({
    page: z.coerce.number().int().min(1).default(1),
    limit: z.coerce.number().int().min(1).max(100).default(10),
    status: z.enum(['Y', 'N', 'A']).optional(),
    search: z.string().trim().optional(),
  }),
  params: z.object({}).optional(),
  body: z.object({}).optional(),
});

module.exports = {
  createUserSchema,
  updateUserSchema,
  getUserByIdSchema,
  listUsersSchema,
};