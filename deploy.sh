#!/bin/bash
# Deploy to Vercel - One-Click Deployment Script
# Usage: ./deploy.sh [vercel-token]
# Or simply run: ./deploy.sh and login via browser

set -e

echo "🚀 Dreamon Dinosaur Toys - Vercel Deployment"
echo "============================================"

cd "$(dirname "$0")"

# Check for token
if [ -n "$1" ]; then
  echo "🔑 Using provided Vercel token..."
  VERCEL_TOKEN="$1"
else
  echo "📋 No token provided. Checking for stored credentials..."
  if [ -d "$HOME/.vercel" ]; then
    echo "✅ Found Vercel credentials"
  else
    echo ""
    echo "⚠️  No Vercel credentials found. Please login first:"
    echo ""
    echo "   1. Visit: https://vercel.com/new"
    echo "   2. Create account / Login"
    echo "   3. Go to Settings → Tokens → Create"
    echo "   4. Run: ./deploy.sh YOUR_TOKEN_HERE"
    echo ""
    echo "   OR deploy manually:"
    echo "   1. Push to GitHub"
    echo "   2. Visit https://vercel.com/new"
    echo "   3. Import from GitHub"
    echo ""
    exit 1
  fi
fi

# Deploy using token
if [ -n "$VERCEL_TOKEN" ]; then
  echo "📦 Deploying to Vercel..."
  npx vercel deploy \
    --token="$VERCEL_TOKEN" \
    --prod \
    --yes \
    --name="dreamon-dinosaur-toys"

  echo ""
  echo "✅ Deployment complete!"
fi
