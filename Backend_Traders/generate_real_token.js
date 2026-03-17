const zerodhaService = require('./src/services/zerodhaService');
require('dotenv').config();

async function generateRealToken() {
    const requestToken = process.env.KITE_REQUEST_TOKEN;
    const userId = 1; // Primary Admin User

    console.log(`🚀 Exchanging Request Token: ${requestToken} for User ID: ${userId}...`);

    try {
        const session = await zerodhaService.generateSession(requestToken, userId);
        console.log('✅ Real Access Token Generated Successfully!');
        console.log('🔑 Access Token:', session.access_token);
        console.log('📊 User Name:', session.user_name);
        process.exit(0);
    } catch (err) {
        console.error('❌ Failed to generate real token:', err.message);
        if (err.message.includes('Token is invalid')) {
            console.error('💡 Hint: Request tokens are short-lived. Please provide a fresh one if this error persists.');
        }
        process.exit(1);
    }
}

generateRealToken();
