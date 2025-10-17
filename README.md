# Open Agent Builder - Complete Local Development Stack

<p align="center">
  <img src="https://media4.giphy.com/media/v1.Y2lkPTc5MGI3NjExcGNoY25xY2ptZTZtcDN6czBmdXJ2dnpkdWVjcXlqNXNhdjgyZXpkaiZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9Zw/tWtopK29eXAbvaDpi5/giphy.gif" alt="Open Agent Builder Demo" width="100%" />
</p>

<div align="center">

**Build, test, and deploy AI agent workflows with a visual no-code interface**

[![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](https://choosealicense.com/licenses/mit/)
[![Firecrawl](https://img.shields.io/badge/Powered%20by-Firecrawl-orange)](https://firecrawl.dev)
[![Docker](https://img.shields.io/badge/Docker-Ready-blue)](https://docker.com)

[Quick Start](#-quick-start) • [Architecture](#-architecture) • [Documentation](#-documentation)

</div>

---

## 🚀 Vishwajeet's Contribution

This enhanced repository provides a **complete local development stack** for Open Agent Builder with seamless Docker integration and authentication bypass for immediate productivity.

### 🔓 **Authentication Removal for Local Development**
- **Complete authentication bypass** for seamless local development
- **No login required** - users can immediately start building workflows
- **Clerk integration disabled** with proper fallbacks
- **Convex auth config simplified** for local-only usage
- **"Local Dev Mode" indicator** in the UI for clear development context

### 🐳 **Docker-First Local Setup**
- **Full Docker integration** with locally running Firecrawl instance
- **Self-hosted Firecrawl** running on `localhost:3002` via Docker Compose
- **Firecrawl MCP Server** running on `localhost:3000` with proper configuration
- **Easy setup** with `docker-compose up` for complete local environment
- **Environment variable configuration** for seamless Docker networking

### 🤖 **Together AI Integration**
- **Native Together AI support** with OpenAI-compatible API calls
- **Multiple Together AI models** available:
  - Llama 3 8B/70B Instruct Turbo
  - Qwen 2.5 7B Instruct Turbo
  - Mixtral 8x7B Instruct
  - Llama 4 Maverick 17B Instruct FP8
- **Proper API key management** through Settings → API Keys
- **MCP tool compatibility** (limited but functional)

### 🎯 **Custom Model Input Support**
- **"Custom Model..." option** in all LLM selection dropdowns
- **Free-form model input** allowing any `provider/model-name` format
- **Real-time validation** with helpful examples
- **Seamless switching** between predefined and custom models
- **Visual indicators** for custom models in the UI
- **Examples provided** for common providers (Together AI, Anthropic, OpenAI, Groq)

### 🔧 **Critical Bug Fixes & Optimizations**
- **LangGraph UnreachableNodeError fix** - Added edge validation to prevent invalid node connections
- **TypeScript compilation errors resolved** - Fixed baseURL property issues and type mismatches
- **Edge cleanup automation** - Invalid edges are automatically removed during workflow execution
- **Real-time edge validation** - Prevents workflow execution failures from malformed connections
- **Robust error handling** - Better error messages and graceful degradation

---

## 📁 Repository Structure

This repository contains three main components for a complete Open Agent Builder setup:

```
openai-agents-sdk/
├── 🔥 firecrawl/                    # Self-hosted Firecrawl web scraping engine
│   ├── docker-compose.yaml         # Docker setup for local Firecrawl
│   ├── apps/                        # Firecrawl API and services
│   └── SELF_HOST.md                 # Self-hosting documentation
│
├── 🔌 firecrawl-mcp-server/         # MCP server for Firecrawl integration
│   ├── Dockerfile                   # Docker configuration
│   ├── local_server_setup.md        # Local setup guide
│   └── src/                         # MCP server source code
│
└── 🎨 open-agent-builder/           # Visual workflow builder application
    ├── app/                         # Next.js application
    ├── components/                  # React components
    ├── lib/                         # Core libraries and utilities
    ├── convex/                      # Database schema and functions
    └── README.md                    # Detailed application documentation
```

---

## 🚀 Quick Start

### Prerequisites
- **Node.js 18+** installed
- **Docker** installed and running
- **At least one LLM API key** (Anthropic, OpenAI, Groq, or Together AI)
- **Convex account** - [Sign up free](https://convex.dev)

### Complete Setup in 5 Steps

#### Option A: Quick Setup (Automated)
```bash
git clone https://github.com/firecrawl/firecrawl-open-agent-builder.git
cd firecrawl-open-agent-builder
chmod +x setup.sh
./setup.sh
```

#### Option B: Manual Setup

#### 1. Clone and Install
```bash
git clone https://github.com/firecrawl/firecrawl-open-agent-builder.git
cd firecrawl-open-agent-builder/open-agent-builder
npm install
```

#### 2. Set Up Database (Convex)
```bash
# Install Convex CLI globally
npm install -g convex

# Initialize Convex project
cd open-agent-builder
npx convex dev
```
This opens your browser to create/link a Convex project and generates `NEXT_PUBLIC_CONVEX_URL` in `.env.local`.

#### 3. Start Firecrawl Locally (Docker)
```bash
# Navigate to Firecrawl directory
cd ../firecrawl

# Start Firecrawl with Docker Compose
docker-compose up -d

# Verify Firecrawl is running
curl http://localhost:3002/health
```

#### 4. Start Firecrawl MCP Server (Docker)
```bash
# Navigate to Firecrawl MCP Server directory
cd ../firecrawl-mcp-server

# Build and run MCP server
docker build -t firecrawl-mcp-server .
docker run -d --name firecrawl-mcp-server \
  -p 3000:3000 \
  -e FIRECRAWL_API_URL=http://host.docker.internal:3002 \
  -e FIRECRAWL_API_KEY=local-dev-key \
  firecrawl-mcp-server:latest

# Verify MCP server is running
curl http://localhost:3000/health
```

#### 5. Configure and Start Open Agent Builder
```bash
# Back to open-agent-builder directory
cd ../open-agent-builder

# Create .env.local with your configuration
cat > .env.local << EOF
# Convex Database (Required)
NEXT_PUBLIC_CONVEX_URL=your-convex-url-here

# Optional: Default LLM API keys (can also be added in UI)
ANTHROPIC_API_KEY=sk-ant-...
OPENAI_API_KEY=sk-...
GROQ_API_KEY=gsk_...
TOGETHER_API_KEY=...
EOF

# Start the application
npm run dev
```

🎉 **Visit [http://localhost:3001](http://localhost:3001) - No login required!**

---

## 🏗️ Architecture
![Architecture](./image.png)

---

## 🎯 What You Can Build

### Visual Workflow Builder
- **Drag-and-drop interface** for building agent workflows
- **Real-time execution** with streaming updates
- **8 core node types**: Start, Agent, MCP Tools, Transform, If/Else, While Loop, User Approval, End
- **Template library** with pre-built workflows
- **MCP protocol support** for extensible tool integration

### Web Scraping & Data Extraction
- **Native Firecrawl integration** for web scraping and searching
- **Structured data extraction** with JSON schema validation
- **Multi-page crawling** with pagination support
- **Content transformation** and analysis
- **Human-in-the-loop** approvals for sensitive operations

### AI Agent Pipelines
- **Multi-step AI workflows** with conditional routing
- **Custom model support** for any provider
- **MCP tool integration** for external services
- **Real-time streaming** execution updates
- **Error handling** and retry mechanisms

---

## 🔧 Configuration

### Environment Variables

**Required:**
```bash
NEXT_PUBLIC_CONVEX_URL=your-convex-url-here
```

**Optional (can be added in UI instead):**
```bash
ANTHROPIC_API_KEY=sk-ant-...          # Claude models (Recommended for MCP)
OPENAI_API_KEY=sk-...                 # GPT models
GROQ_API_KEY=gsk_...                  # Fast inference models
TOGETHER_API_KEY=...                  # Open models (Llama, Qwen, Mixtral)
```

### Docker Services

**Firecrawl (Port 3002):**
- Web scraping API
- Playwright service for JavaScript rendering
- Redis for caching
- PostgreSQL for queuing

**Firecrawl MCP Server (Port 3000):**
- MCP protocol server
- Tool discovery and execution
- HTTP streamable mode

---

## 📚 Documentation

- **[Firecrawl Self-Hosting Guide](./firecrawl/SELF_HOST.md)** - Complete Firecrawl setup
- **[MCP Server Setup](./firecrawl-mcp-server/local_server_setup.md)** - MCP server configuration

---

## 🚀 Key Features

### 🔓 **No Authentication Required**
- Immediate access to all features
- Perfect for local development and testing
- No external service dependencies

### 🐳 **Docker-First Architecture**
- Self-hosted Firecrawl with Docker Compose
- MCP server containerization
- Easy deployment and scaling

### 🤖 **Multi-LLM Support**
- Anthropic Claude (Recommended for MCP)
- OpenAI GPT models
- Groq fast inference
- Together AI open models
- **Custom model input** for any provider

### 🔌 **MCP Protocol Integration**
- Native MCP server support
- Extensible tool ecosystem
- Protocol-compliant integrations

### 🎨 **Visual Workflow Builder**
- Drag-and-drop interface
- Real-time execution monitoring
- Template library
- Export capabilities

---

## 🛠️ Development

### Running Tests
```bash
cd open-agent-builder
npm run test
npm run test:e2e
```

### Building for Production
```bash
cd open-agent-builder
npm run build
```

### Docker Management
```bash
# Start all services
cd firecrawl && docker-compose up -d
cd ../firecrawl-mcp-server && docker run -d --name firecrawl-mcp-server ...

# Stop services
cd firecrawl && docker-compose down
docker stop firecrawl-mcp-server && docker rm firecrawl-mcp-server

# View logs
cd firecrawl && docker-compose logs -f
docker logs firecrawl-mcp-server
```

---

## 🙏 Acknowledgments

- **[Firecrawl](https://firecrawl.dev)** - Web scraping and crawling engine