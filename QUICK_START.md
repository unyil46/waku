# 🚀 QUICK START GUIDE

## Prerequisites Checklist

- [ ] PHP 8.2+ installed
- [ ] MySQL 8.0+ installed
- [ ] Composer installed
- [ ] Git installed
- [ ] Meta WhatsApp Business Account
- [ ] Meta WhatsApp API Token

---

## Setup in 10 Minutes

### Step 1: Clone & Install (2 min)

```bash
# Clone repository
git clone https://github.com/yourusername/whatsapp-gateway.git
cd whatsapp-gateway

# Install dependencies
composer install
```

### Step 2: Database Setup (2 min)

```bash
# Create database
mysql -u root -p
CREATE DATABASE whatsapp_gateway;
exit;

# Import schema
mysql -u root -p whatsapp_gateway < whatsapp_gateway_schema.sql
```

### Step 3: Configure Environment (2 min)

```bash
# Copy environment file
cp .env.example .env

# Edit configuration
nano .env
```

**Update these values:**
```
database.default.username = root
database.default.password = your_password
WHATSAPP_PHONE_NUMBER_ID = your_phone_id
WHATSAPP_ACCESS_TOKEN = your_meta_token
WHATSAPP_WEBHOOK_VERIFY_TOKEN = your_verify_token
```

### Step 4: Generate Encryption Key (30 sec)

```bash
php spark key:generate
```

### Step 5: Set Permissions (30 sec)

```bash
chmod -R 755 writable/
```

### Step 6: Run Application (30 sec)

```bash
php spark serve
```

### Step 7: Test API (1 min)

```bash
# Test health check
curl http://localhost:8080/api/v1/health

# Test login
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"Admin123!"}'
```

### Step 8: Configure Meta Webhook (2 min)

1. Go to Meta Business Manager
2. Navigate to WhatsApp → Configuration
3. Set Webhook URL: `https://yourdomain.com/api/v1/webhooks/meta-callback`
4. Set Verify Token: (from your .env)
5. Subscribe to: messages, message_status

---

## ✅ Verification Checklist

- [ ] Database created and schema imported
- [ ] `.env` file configured
- [ ] Encryption key generated
- [ ] Permissions set correctly
- [ ] Application starts without errors
- [ ] Health check returns OK
- [ ] Login works and returns JWT token
- [ ] Meta webhook verified successfully

---

## 🎯 Next Steps

1. **Change default password:**
   ```bash
   curl -X PUT http://localhost:8080/api/v1/users/1/password \
     -H "Authorization: Bearer YOUR_TOKEN" \
     -d '{"old_password":"Admin123!","new_password":"YourNewPass!"}'
   ```

2. **Create test application:**
   ```bash
   curl -X POST http://localhost:8080/api/v1/applications \
     -H "Authorization: Bearer YOUR_TOKEN" \
     -d '{"name":"Test App","webhook_url":"https://test.com/webhook"}'
   ```

3. **Send test message:**
   ```bash
   curl -X POST http://localhost:8080/api/v1/messages/send \
     -H "Authorization: Bearer YOUR_APP_TOKEN" \
     -d '{"phone":"+6281234567890","template":"hello_world"}'
   ```

---

## 🆘 Troubleshooting

### Issue: Database connection failed
```bash
# Check database credentials in .env
# Verify MySQL is running:
sudo systemctl status mysql
```

### Issue: Permission denied
```bash
# Fix permissions:
sudo chown -R $USER:$USER writable/
chmod -R 755 writable/
```

### Issue: Composer not found
```bash
# Install Composer:
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer
```

### Issue: Webhook verification failed
```bash
# Check:
1. Webhook URL is publicly accessible (not localhost)
2. SSL certificate is valid
3. Verify token matches exactly
4. Check webhook logs: writable/logs/
```

---

## 📚 Documentation

- [Full API Documentation](docs/API.md)
- [Deployment Guide](docs/DEPLOYMENT.md)
- [Architecture Overview](docs/ARCHITECTURE.md)

---

**Ready to integrate? Start with the API documentation! 📖**
