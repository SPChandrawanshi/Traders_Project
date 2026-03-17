const mysql = require('mysql2/promise');
require('dotenv').config();

async function checkDatabase() {
  const url = process.env.DATABASE_URL;
  console.log('🔍 Checking Database Connection...');
  console.log('📍 URL:', url);

  try {
    const connection = await mysql.createConnection(url);
    console.log('✅ Connected to MySQL successfully!');

    const [rows] = await connection.execute('SHOW TABLES');
    console.log('📂 Tables found:', rows.map(r => Object.values(r)[0]));

    if (rows.length > 0) {
      const [data] = await connection.execute(`SELECT id, username, role, password FROM users`);
      console.log(`📊 Users found:`, data.length);
      data.forEach(u => {
        console.log(`- [${u.id}] User: ${u.username}, Role: ${u.role}, Pwd: ${u.password.substring(0, 10)}...`);
      });
      
      const [tokenData] = await connection.execute(`SELECT COUNT(*) as count FROM zerodha_tokens`);
      console.log(`🔑 Zerodha Tokens Count:`, tokenData[0].count);
    }

    await connection.end();
  } catch (err) {
    console.error('❌ Database Connection Failed:', err.message);
  }
}

checkDatabase();
