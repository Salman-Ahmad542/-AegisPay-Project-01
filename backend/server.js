
const express = require('express');
const mysql = require('mysql2');

const app = express();

const ENV_NAME = process.env.APP_ENV || 'dev';
const PORT = process.env.PORT || 3001;

// MySQL connection pool
const db = mysql.createPool({
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    waitForConnections: true,
    connectionLimit: 10,
    allowPublicKeyRetrieval: true
});

// Backend status API
app.get('/api/status', (req, res) => {
    res.json({
        service: 'AegisPay Settlement',
        environment: ENV_NAME,
        port: PORT
    });
});

// Database connection test API
app.get('/api/db-status', (req, res) => {
    db.query('SELECT NOW() AS database_time', (err, results) => {
        if (err) {
            console.error('Database error:', err.message);

            return res.status(500).json({
                database: 'Disconnected',
                error: err.message
            });
        }

        res.json({
            database: 'Connected',
            environment: ENV_NAME,
            database_time: results[0].database_time
        });
    });
});

// Start backend server
app.listen(PORT, () => {
    console.log(`Running ${ENV_NAME} on ${PORT}`);
});
