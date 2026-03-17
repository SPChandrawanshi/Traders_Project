const mysql = require('mysql2/promise');
require('dotenv').config();

let dbConfig = {
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME || 'traders_db',
  waitForConnections: true,
  connectionLimit: 10,
  queueLimit: 0
};

// Parse DATABASE_URL if provided
if (process.env.DATABASE_URL) {
    try {
        const url = new URL(process.env.DATABASE_URL);
        dbConfig.host = url.hostname;
        dbConfig.user = url.username;
        dbConfig.password = url.password;
        dbConfig.database = url.pathname.replace('/', '');
    } catch (e) {
        console.error('Failed to parse DATABASE_URL, using defaults');
    }
}

const pool = mysql.createPool(dbConfig);

// Test connection
pool.getConnection()
  .then(connection => {
    console.log('✅ MySQL Connected Successfully');
    connection.release();
  })
  .catch(err => {
    console.error('❌ MySQL Connection Failed:', err.message);
  });

module.exports = pool;
