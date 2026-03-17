const { KiteConnect } = require('kiteconnect');
const pool = require('../config/db');

const API_KEY = process.env.ZERODHA_API_KEY;
const API_SECRET = process.env.ZERODHA_API_SECRET;

class ZerodhaService {
  constructor() {
    this.kc = new KiteConnect({
      api_key: API_KEY,
    });
  }

  getLoginUrl() {
    return `https://kite.trade/connect/login?api_key=${API_KEY}&v=3`;
  }

  async generateSession(requestToken, userId) {
    try {
      const response = await this.kc.generateSession(requestToken, API_SECRET);
      
      // Store the token in the database using MySQL pool
      await pool.execute('DELETE FROM zerodha_tokens WHERE user_id = ?', [userId]);
      await pool.execute(
        'INSERT INTO zerodha_tokens (user_id, access_token) VALUES (?, ?)',
        [userId, response.access_token]
      );

      console.log(`✅ Zerodha session generated and stored for user ${userId}`);
      return response;
    } catch (err) {
      console.error('❌ Error generating Zerodha session:', err);
      throw err;
    }
  }

  async generateMockSession(userId) {
    try {
      const dummyToken = 'DUMMY_ACCESS_TOKEN_' + Date.now();
      
      console.log('⏳ Storing mock token in DB using MySQL pool...');
      await pool.execute('DELETE FROM zerodha_tokens WHERE user_id = ?', [userId]);
      await pool.execute(
        'INSERT INTO zerodha_tokens (user_id, access_token) VALUES (?, ?)',
        [userId, dummyToken]
      );

      console.log(`✅ Mock Zerodha session generated for user ${userId}`);
      return {
        access_token: dummyToken,
        user_id: 'MOCK_USER',
        user_name: 'Mock Trader'
      };
    } catch (err) {
      console.error('❌ Error generating mock Zerodha session:', err);
      throw err;
    }
  }

  async getLatestToken(userId) {
    const [rows] = await pool.execute(
      'SELECT access_token FROM zerodha_tokens WHERE user_id = ? ORDER BY created_at DESC LIMIT 1',
      [userId]
    );
    return rows.length > 0 ? rows[0].access_token : null;
  }

  async getProfile(userId) {
    const accessToken = await this.getLatestToken(userId);
    if (!accessToken) throw new Error('Zerodha access token not found. Please log in.');

    const kc = new KiteConnect({
      api_key: API_KEY,
      access_token: accessToken
    });

    return await kc.getProfile();
  }

  async getQuote(userId, instruments) {
    const accessToken = await this.getLatestToken(userId);
    if (!accessToken) throw new Error('Zerodha access token not found.');

    const kc = new KiteConnect({
      api_key: API_KEY,
      access_token: accessToken
    });

    return await kc.getQuote(instruments);
  }
}

module.exports = new ZerodhaService();
