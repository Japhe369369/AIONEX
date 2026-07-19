# AIONEX AI Service

Intelligent API service powering AIONEX's AI features.

## Features

- 🤖 AI Chat Assistant
- 📝 Natural Language Processing (NLP)
- 🖼️ Image Analysis
- 🎤 Voice Processing
- 📊 AI Recommendations
- 🔗 AI APIs for Android, Windows, Web, and Backend

## Tech Stack

- **Framework**: FastAPI
- **AI/ML**: TensorFlow, PyTorch, Transformers
- **NLP**: NLTK, SpaCy, TextBlob
- **Database**: PostgreSQL, Redis
- **Container**: Docker

## Getting Started

### Prerequisites

- Python 3.11+
- pip
- virtualenv

### Installation

\\\ash
# Clone the repository
git clone https://github.com/aionex/ai-service.git
cd ai-service

# Create virtual environment
python -m venv venv

# Activate virtual environment
source venv/bin/activate  # Linux/macOS
.\venv\Scripts\activate   # Windows

# Install dependencies
pip install -r requirements.txt

# Run the server
uvicorn app.main:app --reload --host 0.0.0.0 --port 5000
\\\

## API Documentation

- **Swagger UI**: http://localhost:5000/api/docs
- **ReDoc**: http://localhost:5000/api/redoc

## Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| / | GET | Welcome message |
| /health | GET | Health check |
| /api/v1/ai/chat | POST | AI chat assistant |
| /api/v1/ai/predict | POST | AI predictions |
| /api/v1/ai/analyze | POST | Text analysis |
| /api/v1/ai/image | POST | Image analysis |

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| PROJECT_NAME | Project name | AIONEX AI Service |
| VERSION | API version | 1.0.0 |
| HOST | Server host | 0.0.0.0 |
| PORT | Server port | 5000 |
| DEBUG | Debug mode | True |
| OPENAI_API_KEY | OpenAI API key | - |

## Docker

\\\ash
# Build the image
docker build -t aionex-ai-service .

# Run the container
docker run -p 5000:5000 aionex-ai-service
\\\

## Testing

\\\ash
# Run tests
pytest

# Run tests with coverage
pytest --cov=app tests/
\\\

## License

MIT - See LICENSE file for details
