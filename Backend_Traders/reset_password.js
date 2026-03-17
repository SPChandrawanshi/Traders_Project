const mysql = require('mysql2/promise');
const bcrypt = require('bcryptjs');
require('dotenv').config();

async function resetPassword() {
  const url = process.env.DATABASE_URL;
  console.log('🔄 Resetting admin password...');

  try {
    const connection = await mysql.createConnection(url);
    const hashedPassword = await bcrypt.hash('1234', 10);
    
    const [result] = await connection.execute(
      'UPDATE users SET password = ? WHERE username = ?',
      [hashedPassword, 'admin']
    );

    if (result.affectedRows > 0) {
      console.log('✅ Password for user "admin" has been reset to: 1234');
    } else {
      console.log('❌ User "admin" not found.');
    }

    await connection.end();
  } catch (err) {
    console.error('❌ Failed to reset password:', err.message);
  }
}

resetPassword();
