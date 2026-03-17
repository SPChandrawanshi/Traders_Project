const express = require('express');
const zerodhaController = require('../controllers/zerodhaController');
const { authMiddleware } = require('../middleware/auth');

const router = express.Router();

// Public routes for OAuth flow
router.get('/login', zerodhaController.login);
router.get('/mock-login', zerodhaController.mockLogin);
router.get('/callback', zerodhaController.callback);

// Protected Zerodha routes
router.get('/profile', authMiddleware, zerodhaController.getProfile);
router.get('/quote', authMiddleware, zerodhaController.getQuote);

module.exports = router;
