#!/bin/bash

# Firecrawl Open Agent Builder - Quick Setup Script
# This script helps you set up the complete local development environment

set -e

echo "🚀 Setting up Firecrawl Open Agent Builder..."
echo "=============================================="

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command -v convex &> /dev/null; then
    echo "📦 Installing Convex CLI..."
    npm install -g convex
fi

echo "✅ Prerequisites check passed!"

# Install dependencies
echo "📦 Installing dependencies..."
cd open-agent-builder
npm install
cd ..

# Set up Convex
echo "🗄️ Setting up Convex database..."
cd open-agent-builder
echo "Please follow the Convex setup instructions in your browser..."
npx convex dev &
CONVEX_PID=$!
cd ..

# Wait a moment for Convex to start
sleep 5

# Start Firecrawl
echo "🔥 Starting Firecrawl (Docker)..."
cd firecrawl
docker-compose up -d
echo "✅ Firecrawl started on http://localhost:3002"
cd ..

# Start Firecrawl MCP Server
echo "🔌 Starting Firecrawl MCP Server (Docker)..."
cd firecrawl-mcp-server
docker build -t firecrawl-mcp-server .
docker run -d --name firecrawl-mcp-server \
  -p 3000:3000 \
  -e FIRECRAWL_API_URL=http://host.docker.internal:3002 \
  -e FIRECRAWL_API_KEY=local-dev-key \
  firecrawl-mcp-server:latest
echo "✅ Firecrawl MCP Server started on http://localhost:3000"
cd ..

# Start Open Agent Builder
echo "🎨 Starting Open Agent Builder..."
cd open-agent-builder
echo "Starting development server..."
echo "🎉 Visit http://localhost:3001 to access the application!"
echo "📝 Don't forget to add your LLM API keys in Settings → API Keys"
npm run dev
