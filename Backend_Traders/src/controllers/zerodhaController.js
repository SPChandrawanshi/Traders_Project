const zerodhaService = require('../services/zerodhaService');

exports.login = (req, res) => {
  const url = zerodhaService.getLoginUrl();
  res.redirect(url);
};

exports.callback = async (req, res) => {
  const { request_token } = req.query;
  // In a real app, you'd get the userId from a temporary session or cookie
  // For this integration, we'll assume a default user or use the one from JWT if available
  // Here we use req.user.id if available from middleware
  const userId = req.user ? req.user.id : 1; 

  if (!request_token) {
    return res.status(400).json({ status: 'error', message: 'Request token missing' });
  }

  try {
    const session = await zerodhaService.generateSession(request_token, userId);
    res.json({
      status: 'success',
      message: 'Access token generated and stored successfully',
      data: {
        user_id: session.user_id,
        user_name: session.user_name,
        access_token: session.access_token
      }
    });
  } catch (err) {
    res.status(500).json({ status: 'error', message: err.message });
  }
};

exports.mockLogin = async (req, res) => {
  console.log('🚀 Received mock login request');
  const userId = req.user ? req.user.id : 1; 
  console.log('👤 Target User ID:', userId);
  try {
    console.log('⏳ Generating mock session...');
    const session = await zerodhaService.generateMockSession(userId);
    console.log('✅ Mock session generated:', session.access_token);
    res.json({
      status: 'success',
      message: 'Mock Access token generated successfully',
      data: session
    });
  } catch (err) {
    console.error('❌ Mock Login Error:', err.message);
    res.status(500).json({ status: 'error', message: err.message });
  }
};

exports.getProfile = async (req, res) => {
  try {
    const profile = await zerodhaService.getProfile(req.user.id);
    res.json({ status: 'success', data: profile });
  } catch (err) {
    res.status(500).json({ status: 'error', message: err.message });
  }
};

exports.getQuote = async (req, res) => {
  const { i } = req.query;
  if (!i) return res.status(400).json({ status: 'error', message: 'Instrument required' });

  try {
    const quote = await zerodhaService.getQuote(req.user.id, i.split(','));
    res.json({ status: 'success', data: quote });
  } catch (err) {
    res.status(500).json({ status: 'error', message: err.message });
  }
};
