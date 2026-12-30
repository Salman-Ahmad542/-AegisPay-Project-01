#!/bin/bash
# setup_project1.sh - Creates AegisPay starter files & simulated permission lock
mkdir -p ~/aegispay-platform/{frontend,backend,k8s,.github/workflows}
cd ~/aegispay-platform
cat << 'EOF' > backend/server.js
const express = require('express');
const mysql = require('mysql2');
const app = express();
const ENV_NAME = process.env.APP_ENV || 'dev';
const PORT = process.env.PORT || 3001;
app.get('/api/status', (req, res) => {
res.json({ service: 'AegisPay Settlement', environment: ENV_NAME, port: PORT });
});
app.listen(PORT, () => console.log(`Running ${ENV_NAME} on ${PORT}`));
EOF
cat << 'EOF' > backend/package.json
{
"name": "aegispay-backend",
"version": "1.0.0",
"main": "server.js",
"scripts": { "start": "node server.js" },
"dependencies": { "express": "^4.18.2", "mysql2": "^3.6.0" }
}
EOF
cat << 'EOF' > frontend/index.html
<!DOCTYPE html>
<html>
<head><title>AegisPay Unified Portal</title></head>
<body>
<h1>AegisPay Merchant Portal</h1>
<button onclick="fetch('/dev/api/
status').then(r=>r.json()).then(d=>alert(JSON.stringify(d)))">Check Dev</button>
<button onclick="fetch('/testing/api/
status').then(r=>r.json()).then(d=>alert(JSON.stringify(d)))">Check Testing</button>
<button onclick="fetch('/staging/api/
status').then(r=>r.json()).then(d=>alert(JSON.stringify(d)))">Check Staging</button>
</body>
</html>
EOF
# Simulate Broken Linux Ownership & Permissions
sudo mkdir -p /var/www/aegispay
sudo cp frontend/index.html /var/www/aegispay/
sudo chown -R root:root /var/www/aegispay
sudo chmod -R 700 /var/www/aegispay
echo "Condition Ready: /var/www/aegispay is locked (700 root:root) and Git repo is uninitialized."
