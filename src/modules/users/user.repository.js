const pool = require('../../config/db');

const SAFE_COLUMNS = `
  id,
  user_email,
  user_full_name,
  user_role,
  user_type,
  user_uid,
  user_phone,
  user_created_on,
  user_created_by,
  user_status,
  user_login_date_time,
  password_updated_on,
  user_status_updated_by,
  user_status_updated_on
`;

class UserRepository {
  async findByEmail(email) {
    const [rows] = await pool.execute(
      `SELECT id, user_email, user_password, user_status FROM users WHERE user_email = ? LIMIT 1`,
      [email]
    );
    return rows[0] || null;
  }

  async findByUid(uid) {
    const [rows] = await pool.execute(
      `SELECT id, user_uid FROM users WHERE user_uid = ? LIMIT 1`,
      [uid]
    );
    return rows[0] || null;
  }

  async findById(id) {
    const [rows] = await pool.execute(
      `SELECT ${SAFE_COLUMNS} FROM users WHERE id = ? LIMIT 1`,
      [id]
    );
    return rows[0] || null;
  }

  async findAll({ limit, offset, status, search }) {
    const conditions = [];
    const params = [];

    if (status) {
      conditions.push('user_status = ?');
      params.push(status);
    } else {
      conditions.push("user_status != 'A'");
    }

    if (search) {
      conditions.push('(user_email LIKE ? OR user_full_name LIKE ? OR user_uid LIKE ?)');
      const term = `%${search}%`;
      params.push(term, term, term);
    }

    const whereClause = conditions.length ? `WHERE ${conditions.join(' AND ')}` : '';

    const [rows] = await pool.query(
      `SELECT ${SAFE_COLUMNS}
       FROM users
       ${whereClause}
       ORDER BY id DESC
       LIMIT ? OFFSET ?`,
      [...params, Number(limit), Number(offset)]
    );

    const [countRows] = await pool.query(
      `SELECT COUNT(*) AS total FROM users ${whereClause}`,
      params
    );

    return {
      users: rows,
      total: countRows[0].total,
    };
  }

  async create(userData) {
    const sql = `
      INSERT INTO users (
        user_email,
        user_password,
        user_full_name,
        user_role,
        user_type,
        user_uid,
        user_phone,
        user_created_by,
        user_status
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;

    const params = [
      userData.user_email,
      userData.user_password,
      userData.user_full_name ?? null,
      userData.user_role ?? null,
      userData.user_type || 'U',
      userData.user_uid ?? null,
      userData.user_phone ?? null,
      userData.user_created_by ?? null,
      userData.user_status || 'N',
    ];

    const [result] = await pool.execute(sql, params);
    return this.findById(result.insertId);
  }

  async update(id, updateData) {
    const fields = [];
    const params = [];

    const allowedFields = [
      'user_full_name',
      'user_role',
      'user_type',
      'user_uid',
      'user_phone',
      'user_status',
      'user_status_updated_by',
    ];

    for (const key of allowedFields) {
      if (updateData[key] !== undefined) {
        fields.push(`${key} = ?`);
        params.push(updateData[key]);
      }
    }

    if (updateData.user_status !== undefined) {
      fields.push('user_status_updated_on = NOW()');
    }

    if (fields.length === 0) return this.findById(id);

    params.push(id);

    await pool.execute(
      `UPDATE users SET ${fields.join(', ')} WHERE id = ?`,
      params
    );

    return this.findById(id);
  }

  async archive(id, updatedBy = null) {
    const [result] = await pool.execute(
      `UPDATE users
       SET user_status = 'A',
           user_status_updated_on = NOW(),
           user_status_updated_by = ?
       WHERE id = ? AND user_status != 'A'`,
      [updatedBy, id]
    );
    return result.affectedRows > 0;
  }
}

module.exports = new UserRepository();