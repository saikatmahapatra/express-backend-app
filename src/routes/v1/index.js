const express = require('express');
const userRoutes = require('../../modules/users/user.routes');

const router = express.Router();

router.get('/ping', (req, res) => {
  res.status(200).json({
    success: true,
    message: 'API v1 is running',
  });
});
router.use('/users', userRoutes);

module.exports = router;