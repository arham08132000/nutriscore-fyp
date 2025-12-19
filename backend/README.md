# Backend Server

Backend API server for the NutriScore mobile application.

## 📦 Contents

- `Server.rar`: Compressed backend server files

## 🚀 Setup Instructions

### Prerequisites

- Node.js 16+ or Python 3.10+
- MongoDB or PostgreSQL (depending on implementation)
- API keys for external services

### Installation

1. **Extract Server Files**
```bash
# Install unrar if not available
# Ubuntu/Debian:
sudo apt-get install unrar

# macOS:
brew install unrar

# Extract the archive
unrar x Server.rar
cd Server
```

2. **Install Dependencies**

For Node.js backend:
```bash
npm install
```

For Python backend:
```bash
pip install -r requirements.txt
```

3. **Configure Environment Variables**

Create a `.env` file:
```env
# Server Configuration
PORT=3000
NODE_ENV=production

# Database
DB_HOST=localhost
DB_PORT=27017
DB_NAME=nutriscore

# API Keys
SPOONACULAR_API_KEY=your_spoonacular_key
USDA_API_KEY=your_usda_key

# ML Model Endpoints
MODEL_DETECTION_URL=http://localhost:5000/detect
MODEL_CLASSIFICATION_URL=http://localhost:5000/classify
MODEL_ESTIMATION_URL=http://localhost:5000/estimate

# JWT Secret
JWT_SECRET=your_secret_key_here

# File Upload
MAX_FILE_SIZE=10485760  # 10MB
UPLOAD_PATH=/uploads
```

4. **Database Setup**

```bash
# For MongoDB
mongod --dbpath /path/to/data

# Create initial database
mongo
> use nutriscore
> db.createCollection("users")
> db.createCollection("food_logs")
> db.createCollection("nutrition_data")
```

5. **Start the Server**

```bash
# Development mode
npm run dev

# or for Python
python app.py

# Production mode
npm start
```

The server should now be running on `http://localhost:3000`

## 🔌 API Endpoints

### Authentication

#### POST `/api/auth/register`
Register a new user
```json
{
  "email": "user@example.com",
  "password": "securepassword",
  "name": "John Doe"
}
```

#### POST `/api/auth/login`
Login user
```json
{
  "email": "user@example.com",
  "password": "securepassword"
}
```

#### POST `/api/auth/logout`
Logout user (requires authentication)

### Food Analysis

#### POST `/api/food/analyze`
Analyze food image

**Headers**: `Authorization: Bearer <token>`

**Body**: multipart/form-data
```
image: [file]
```

**Response**:
```json
{
  "success": true,
  "data": {
    "detected_items": ["burger", "fries"],
    "classifications": {
      "burger": {
        "confidence": 0.95,
        "class": "burger"
      }
    },
    "estimations": {
      "burger": {
        "weight_grams": 235,
        "calories": 540,
        "protein": 28.5,
        "fat": 32.1,
        "carbs": 39.2
      }
    }
  }
}
```

#### GET `/api/food/history`
Get user's food analysis history

**Headers**: `Authorization: Bearer <token>`

**Query Parameters**:
- `from`: Start date (ISO format)
- `to`: End date (ISO format)
- `limit`: Number of records

### Recommendations

#### POST `/api/recommendations/recipes`
Get recipe recommendations

**Headers**: `Authorization: Bearer <token>`

**Body**:
```json
{
  "min_calories": 100,
  "max_calories": 500,
  "min_protein": 10,
  "max_protein": 50
}
```

**Response**:
```json
{
  "success": true,
  "recipes": [
    {
      "id": 632021,
      "title": "Ahi Tuna Ceviche",
      "image": "https://...",
      "calories": 117,
      "protein": 16,
      "fat": 4
    }
  ]
}
```

### User Profile

#### GET `/api/user/profile`
Get user profile

**Headers**: `Authorization: Bearer <token>`

#### PUT `/api/user/profile`
Update user profile

**Headers**: `Authorization: Bearer <token>`

**Body**:
```json
{
  "name": "John Doe",
  "age": 25,
  "weight": 70,
  "height": 175,
  "activity_level": "moderate"
}
```

## 🗄️ Database Schema

### Users Collection
```javascript
{
  _id: ObjectId,
  email: String,
  password: String (hashed),
  name: String,
  profile: {
    age: Number,
    weight: Number,
    height: Number,
    activity_level: String,
    dietary_preferences: [String]
  },
  created_at: Date,
  updated_at: Date
}
```

### Food Logs Collection
```javascript
{
  _id: ObjectId,
  user_id: ObjectId,
  image_url: String,
  detected_items: [String],
  classifications: Object,
  estimations: Object,
  timestamp: Date,
  meal_type: String // breakfast, lunch, dinner, snack
}
```

### Nutrition Data Collection
```javascript
{
  _id: ObjectId,
  food_name: String,
  serving_size: Number,
  calories: Number,
  protein: Number,
  fat: Number,
  carbohydrates: Number,
  fiber: Number,
  sugar: Number,
  sodium: Number,
  cholesterol: Number,
  source: String // USDA, custom, etc.
}
```

## 🔐 Security

### Authentication
- JWT-based authentication
- Password hashing using bcrypt
- Token expiration: 7 days

### API Rate Limiting
```javascript
// 100 requests per 15 minutes per IP
rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100
})
```

### CORS Configuration
```javascript
cors({
  origin: ['http://localhost:3000', 'https://nutriscore.app'],
  credentials: true
})
```

### Input Validation
- All inputs validated using Joi or express-validator
- File upload restrictions (type, size)
- SQL injection prevention
- XSS protection

## 🧪 Testing

### Run Tests
```bash
npm test

# With coverage
npm run test:coverage
```

### API Testing with cURL

**Register User**:
```bash
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"test123","name":"Test User"}'
```

**Analyze Food Image**:
```bash
curl -X POST http://localhost:3000/api/food/analyze \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -F "image=@/path/to/food.jpg"
```

## 📊 Monitoring & Logging

### Logging
- Winston for structured logging
- Log levels: error, warn, info, debug
- Log rotation for production

### Health Check
```bash
GET /api/health
```

Response:
```json
{
  "status": "healthy",
  "uptime": 12345,
  "timestamp": "2024-03-04T10:30:00Z"
}
```

## 🚀 Deployment

### Docker Deployment

Create `Dockerfile`:
```dockerfile
FROM node:16-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
```

Build and run:
```bash
docker build -t nutriscore-backend .
docker run -p 3000:3000 nutriscore-backend
```

### Environment-Specific Configs

- Development: `.env.development`
- Staging: `.env.staging`
- Production: `.env.production`

## 🔧 Troubleshooting

### Port Already in Use
```bash
# Find process using port 3000
lsof -i :3000

# Kill process
kill -9 <PID>
```

### Database Connection Issues
```bash
# Check MongoDB status
systemctl status mongod

# Check connection
mongo --eval "db.adminCommand('ping')"
```

### Model API Connection
```bash
# Test model endpoint
curl http://localhost:5000/health
```

## 📚 Additional Resources

- [Express.js Documentation](https://expressjs.com/)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [JWT Best Practices](https://jwt.io/introduction)
- [RESTful API Design](https://restfulapi.net/)

## 🤝 Contributing

1. Follow existing code style
2. Write tests for new features
3. Update API documentation
4. Submit pull request

## 📧 Support

For backend-related issues:
- Email: k201620@nu.edu.pk
- GitHub Issues: [Repository URL]

## 📄 License

MIT License - See LICENSE file for details

---

**Note**: Extract `Server.rar` to access complete backend source code.
