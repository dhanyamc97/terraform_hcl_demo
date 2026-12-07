#!/bin/bash
apt-get update -y
apt-get install -y nginx

HOSTNAME=$(hostname)
PRIVATE_IP=$(hostname -I | awk '{print $1}')

cat <<HTML > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Terraform AWS Deployment</title>
  <style>
    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      background: linear-gradient(135deg, #0f172a, #1e293b);
      color: #f8fafc;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }
    .card {
      background: rgba(30, 41, 59, 0.9);
      border: 1px solid #334155;
      border-radius: 16px;
      padding: 40px;
      max-width: 520px;
      box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
      text-align: center;
    }
    .badge {
      display: inline-block;
      background: #10b98122;
      color: #34d399;
      border: 1px solid #10b98155;
      padding: 6px 14px;
      border-radius: 999px;
      font-size: 13px;
      font-weight: 600;
      margin-bottom: 16px;
    }
    h1 { font-size: 26px; margin: 0 0 12px; }
    p { color: #94a3b8; font-size: 15px; line-height: 1.6; }
    .meta {
      margin-top: 24px;
      background: #0f172a;
      padding: 16px;
      border-radius: 10px;
      text-align: left;
      font-family: monospace;
      font-size: 14px;
      color: #38bdf8;
    }
    .meta div { margin: 6px 0; }
  </style>
</head>
<body>
  <div class="card">
    <div class="badge">● LIVE INFRASTRUCTURE</div>
    <h1>Provisioned with Terraform</h1>
    <p>Automated AWS EC2 Ubuntu instance bootstrapped via Infrastructure as Code.</p>
    <div class="meta">
      <div><strong>Provider:</strong> Amazon Web Services (us-east-1)</div>
      <div><strong>Hostname:</strong> $HOSTNAME</div>
      <div><strong>Internal IP:</strong> $PRIVATE_IP</div>
      <div><strong>Web Server:</strong> Nginx on Ubuntu Linux</div>
    </div>
  </div>
</body>
</html>
HTML

systemctl restart nginx
systemctl enable nginx