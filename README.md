# WhatsApp Gateway API

🚀 **Production-ready WhatsApp Business API Gateway** untuk integrasi multi-aplikasi internal.

## 📋 Features

- ✅ Multi-application support (e-Proposal, HR, Finance, etc)
- ✅ Template message management
- ✅ Incoming/outgoing message handling
- ✅ Real-time webhook processing
- ✅ Message queue system
- ✅ Comprehensive audit logging
- ✅ JWT authentication
- ✅ Role-based access control (Admin, Operator, Supervisor)
- ✅ RESTful API design

## 🛠️ Tech Stack

- **Framework**: CodeIgniter 4.x
- **PHP**: 8.2+
- **Database**: MySQL 8.0+
- **API**: Meta WhatsApp Business API
- **Authentication**: JWT
- **Queue**: Sync (prototype mode)
- **Cache**: File-based

## 📦 Installation

### Prerequisites

- PHP 8.2 or higher
- MySQL 8.0 or higher
- Composer
- Meta WhatsApp Business Account & API Token

### Setup Steps

1. **Clone repository**
   ```bash
   git clone https://github.com/yourusername/whatsapp-gateway.git
   cd whatsapp-gateway
   ```

2. **Install dependencies**
   ```bash
   composer install
   ```

3. **Configure environment**
   ```bash
   cp .env.example .env
   nano .env  # Edit dengan credentials Anda
   ```

4. **Create database**
   ```bash
   mysql -u root -p
   CREATE DATABASE whatsapp_gateway;
   exit;
   ```

5. **Import schema**
   ```bash
   mysql -u root -p whatsapp_gateway < whatsapp_gateway_schema.sql
   ```

6. **Set permissions**
   ```bash
   chmod -R 755 writable/
   ```

7. **Run development server**
   ```bash
   php spark serve
   ```

8. **Access application**
   ```
   http://localhost:8080
   ```

## 🔧 Configuration

### Environment Variables

Edit `.env` file:

```bash
# Database
database.default.hostname = localhost
database.default.database = whatsapp_gateway
database.default.username = root
database.default.password = your_password

# WhatsApp API
WHATSAPP_API_URL = https://graph.facebook.com/v18.0
WHATSAPP_PHONE_NUMBER_ID = your_phone_number_id
WHATSAPP_ACCESS_TOKEN = your_access_token
WHATSAPP_WEBHOOK_VERIFY_TOKEN = your_verify_token

# Encryption
encryption.key = base64:your_encryption_key
```

## 📚 API Documentation

### Authentication

**Login**
```bash
POST /api/v1/auth/login
Content-Type: application/json

{
  "username": "admin",
  "password": "Admin123!"
}

Response:
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": 1,
    "username": "admin",
    "role": "admin"
  }
}
```

### Send Message

**Send Template Message**
```bash
POST /api/v1/messages/send
Authorization: Bearer {token}
Content-Type: application/json

{
  "recipient_phone": "+6281234567890",
  "template_name": "hello_world",
  "parameters": {
    "1": "John Doe"
  }
}

Response:
{
  "success": true,
  "data": {
    "message_id": "msg_123456",
    "status": "queued"
  }
}
```

### Webhook Endpoint

**Meta Callback**
```bash
POST /api/v1/webhooks/meta-callback
Content-Type: application/json
X-Hub-Signature-256: sha256=...

{
  "object": "whatsapp_business_account",
  "entry": [...]
}
```

Full API documentation: [docs/API.md](docs/API.md)

## 🚀 Deployment

### Namecheap Shared Hosting

1. Upload files via FTP/Git
2. Import database schema
3. Configure .env with production credentials
4. Setup Meta webhook URL
5. Enable SSL certificate

Detailed guide: [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md)

## 🧪 Testing

```bash
# Run all tests
./vendor/bin/phpunit

# Run specific test
./vendor/bin/phpunit tests/unit/UserModelTest.php

# Run with coverage
./vendor/bin/phpunit --coverage-html coverage/
```

## 📊 Database Schema

10 core tables:
- `users` - System users
- `applications` - Integrated apps
- `api_credentials` - Encrypted tokens
- `wa_templates` - Message templates
- `wa_conversations` - Chat history
- `wa_messages_outbound` - Outgoing messages
- `wa_messages_inbound` - Incoming messages
- `wa_queue` - Message queue
- `webhook_events` - Webhook logs
- `audit_logs` - Activity logs

## 🔒 Security

- ✅ HTTPS only
- ✅ JWT authentication
- ✅ Input validation & sanitization
- ✅ SQL injection prevention
- ✅ XSS protection
- ✅ CSRF protection
- ✅ Rate limiting
- ✅ Webhook signature verification
- ✅ Password hashing (bcrypt)
- ✅ Encrypted credentials storage

## 📝 License

MIT License - see [LICENSE](LICENSE) file

## 👥 Contributors

- Your Name - Initial work

## 📞 Support

For issues and questions:
- GitHub Issues: https://github.com/yourusername/whatsapp-gateway/issues
- Email: support@yourcompany.com

## 🙏 Acknowledgments

- Meta WhatsApp Business API
- CodeIgniter Framework
- Community contributors

---

**Made with ❤️ for internal application integration**
