# Test Fixtures

## User Fixtures

### Admin User
\\\json
{
  "email": "admin@example.com",
  "password": "Admin123!",
  "firstName": "Admin",
  "lastName": "User",
  "role": "admin"
}
\\\

### Regular User
\\\json
{
  "email": "user@example.com",
  "password": "User123!",
  "firstName": "Regular",
  "lastName": "User",
  "role": "user"
}
\\\

## AI Fixtures

### Model Configuration
\\\json
{
  "name": "sentiment-analysis",
  "version": "1.0.0",
  "type": "nlp",
  "framework": "tensorflow",
  "config": {
    "model": "distilbert-base-uncased",
    "maxLength": 128,
    "batchSize": 32
  }
}
\\\

## File Fixtures

### Test Files
- test-image.jpg
- test-document.pdf
- test-data.csv
- test-config.json
