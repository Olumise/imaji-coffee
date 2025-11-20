require("dotenv").config();
const express = require("express");
const PORT = process.env.PORT;
const { prisma } = require("./lib/prisma");

const app = express();

const TryDatabase = async () => {
	try {
		await prisma.$connect();
		console.log("✅ Database connected successfully!");
	} catch (err: any) {
		console.error("❌ Database connection failed:", err.message);
		throw err;
	}
};

app.listen(PORT, () => {
	console.log(`🚀 Server running on port ${PORT}`);
	TryDatabase().catch((err: any) => {
		console.error("Failed to connect to database:", err.message);
	});
});

export {}
