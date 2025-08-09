# AI Infrastructure Stack

A comprehensive AI development environment featuring OpenWebUI, n8n workflow automation, and LiteLLM proxy with PostgreSQL and Prometheus monitoring.

## 🚀 Quick Start

```bash
# Start OpenWebUI
make open-webui

# Start n8n workflow automation
make n8n

# Start LiteLLM proxy with monitoring
make litellm
```

## 🏗️ Architecture

This stack provides three main services accessible via different ports:

- **OpenWebUI** (`:5050`) - ChatGPT-like web interface
- **n8n** (`:5051`) - Visual workflow automation platform
- **LiteLLM Proxy** (`:5052`) - Unified API gateway for multiple LLM providers

### LiteLLM Stack Components

- **LiteLLM Proxy** - API gateway supporting 100+ LLM providers
- **PostgreSQL** - Database for model configurations and usage tracking
- **Prometheus** - Metrics collection and monitoring

## 📋 Services Overview

### OpenWebUI
- **Port**: 5050
- **Purpose**: ChatGPT-like interface for AI interactions
- **Features**: 
  - Modern web UI for LLM interactions
  - Supports OpenAI API integration
  - Persistent data storage

### n8n Workflow Automation
- **Port**: 5051
- **Purpose**: Visual workflow builder for AI automation
- **Features**:
  - Drag-and-drop workflow creation
  - 400+ integrations
  - Persistent workflow storage

### LiteLLM Proxy
- **Port**: 5052
- **Purpose**: Unified API gateway for multiple LLM providers
- **Features**:
  - Support for 100+ LLM providers (OpenAI, Anthropic, Cohere, etc.)
  - Request routing and load balancing
  - Usage tracking and analytics
  - Cost management and budgeting

## ⚙️ Configuration

### Environment Variables

Create a `.env` file in the root directory:

```env
# OpenAI API Key (required for all services)
OPENAI_API_KEY=your_openai_api_key_here

# Database configuration (auto-configured)
DATABASE_URL=postgresql://llmproxy:dbpassword9090@db:5432/litellm
```

### LiteLLM Model Configuration

The LiteLLM proxy is configured with GPT-5 model variants in `litellm/litellm_config.yaml`:

- `gpt-5` - Full GPT-5 model
- `gpt-5-mini` - Lightweight GPT-5 variant
- `gpt-5-nano` - Ultra-lightweight GPT-5 variant

## 🛠️ Usage

### Starting Individual Services

```bash
# OpenWebUI only
make open-webui
# Access at http://localhost:5050

# n8n only  
make n8n
# Access at http://localhost:5051

# LiteLLM with full monitoring stack
make litellm
# Access proxy at http://localhost:5052
# Access Prometheus at http://localhost:9090
```

### Using the LiteLLM Proxy

```bash
# Health check
curl -H "Authorization: Bearer LITELLM_KEY" http://localhost:5052/health

# List available models
curl -H "Authorization: Bearer LITELLM_KEY" http://localhost:5052/models

# Make a chat completion request
curl -X POST http://localhost:5052/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer LITELLM_KEY" \
  -d '{
    "model": "gpt-5-nano",
    "messages": [{"role": "user", "content": "Hello!"}]
  }'
```

### Monitoring and Metrics

- **Prometheus**: http://localhost:9090
- **Database**: PostgreSQL on port 5432
- **Health checks**: Built-in for all services

## 📊 Monitoring

The stack includes comprehensive monitoring:

- **Prometheus** collects metrics from LiteLLM
- **PostgreSQL** stores usage data and model configurations
- **Health checks** ensure service availability
- **Persistent volumes** maintain data across restarts

## 🔧 Development

### File Structure

```
ai/
├── compose.yaml              # OpenWebUI + n8n services
├── compose.litellm.yaml      # LiteLLM stack with monitoring
├── Makefile                  # Service management commands
├── litellm/
│   ├── litellm_config.yaml   # LiteLLM model configurations
│   └── prometheus.yml        # Prometheus configuration
└── README.md                 # This file
```

### Adding New Models

Edit `litellm/litellm_config.yaml` to add new model configurations:

```yaml
model_list:
  - model_name: your-model-name
    litellm_params:
      model: provider/model-name
      api_key: os.environ/YOUR_API_KEY
```

### Custom Workflows

Use n8n (port 5051) to create automated workflows that can:
- Trigger AI completions based on events
- Process data through multiple AI models
- Integrate with external APIs and databases

## 🚨 Important Notes

- Ensure your `.env` file contains valid API keys
- Services use persistent volumes to maintain data
- Health checks ensure services are ready before dependent services start
- All services restart automatically on failure

## 🔗 Service URLs

- **OpenWebUI**: http://localhost:5050
- **n8n**: http://localhost:5051  
- **LiteLLM Proxy**: http://localhost:5052
- **Prometheus**: http://localhost:9090
- **PostgreSQL**: localhost:5432

---

*This stack provides a complete AI development environment with visual interfaces, workflow automation, and comprehensive monitoring.*
