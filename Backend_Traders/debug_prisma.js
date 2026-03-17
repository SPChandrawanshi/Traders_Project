const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function debugPrisma() {
  console.log('⏳ Connecting to Prisma...');
  try {
    const users = await prisma.user.findMany({ take: 1 });
    console.log('✅ Prisma connected! Users:', users.length);
  } catch (err) {
    console.error('❌ Prisma Error:', err.message);
  } finally {
    await prisma.$disconnect();
  }
}

debugPrisma();
