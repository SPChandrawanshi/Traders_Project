const mysql = require('mysql2/promise');
require('dotenv').config();

async function inspectTrades() {
  const url = process.env.DATABASE_URL;
  try {
    const connection = await mysql.createConnection(url);
    const [rows] = await connection.execute('SELECT id, symbol, type, qty, entry_price, status, entry_time FROM trades ORDER BY entry_time DESC');
    
    console.log('--- TRADES TABLE CONTENT ---');
    if (rows.length === 0) {
      console.log('No trades found in the table.');
    } else {
      console.table(rows);
    }
    await connection.end();
  } catch (err) {
    console.error('Error:', err.message);
  }
}

inspectTrades();
