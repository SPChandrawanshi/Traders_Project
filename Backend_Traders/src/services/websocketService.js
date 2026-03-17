const { KiteTicker } = require('kiteconnect');
const zerodhaService = require('./zerodhaService');

class WebSocketService {
  constructor() {
    this.ticker = null;
  }

  async initialize(userId) {
    try {
      const accessToken = await zerodhaService.getLatestToken(userId);
      const apiKey = process.env.ZERODHA_API_KEY;

      if (!accessToken || accessToken.startsWith('DUMMY_ACCESS_TOKEN')) {
        console.log(`⚠️ ${accessToken ? 'Mock' : 'No'} access token found for user ${userId}. Real WebSocket not started.`);
        return;
      }

      this.ticker = new KiteTicker({
        api_key: apiKey,
        access_token: accessToken
      });

      this.ticker.connect();

      this.ticker.on('ticks', (ticks) => {
        console.log('📈 Live Ticks:', JSON.stringify(ticks, null, 2));
      });

      this.ticker.on('connect', () => {
        console.log('✅ Zerodha WebSocket Connected');
        // Example: Subscribe to specific instrument tokens
        // this.ticker.subscribe([256265]); 
        // this.ticker.setMode(this.ticker.modeFull, [256265]);
      });

      this.ticker.on('error', (error) => {
        console.error('❌ WebSocket Error:', error);
      });

      this.ticker.on('close', (reason) => {
        console.log('🔌 WebSocket Closed:', reason);
      });

    } catch (err) {
      console.error('❌ Failed to initialize Zerodha Ticker:', err.message);
    }
  }
}

module.exports = new WebSocketService();
