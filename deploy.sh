#!/bin/bash

echo "🚀 Campus Traffic Dashboard Deployment Script"
echo "============================================"

# Check if wrangler is installed
if ! command -v wrangler &> /dev/null; then
    echo "❌ Wrangler CLI not found. Installing..."
    npm install -g wrangler
fi

# Build Evidence.dev project
echo "📦 Building Evidence.dev dashboard..."
npm run sources
npm run build

# Check if build was successful
if [ ! -d "build" ]; then
    echo "❌ Build failed. Please check for errors."
    exit 1
fi

echo "✅ Build complete!"

# Deploy to Cloudflare Pages
echo "☁️ Deploying to Cloudflare Pages..."

# Check if this is first deployment
if [ "$1" == "init" ]; then
    echo "Creating new Cloudflare Pages project..."
    wrangler pages project create campus-traffic-dashboard \
        --production-branch main
fi

# Deploy the site
wrangler pages deploy build \
    --project-name=campus-traffic-dashboard \
    --branch=main

echo "✅ Deployment complete!"
echo ""
echo "📌 Next steps:"
echo "1. Go to https://dash.cloudflare.com/pages"
echo "2. Select 'campus-traffic-dashboard' project"
echo "3. Go to Settings > Access Policy"
echo "4. Configure authentication with your university domain"
echo ""
echo "🔗 Your dashboard will be available at:"
echo "   https://campus-traffic-dashboard.pages.dev"
echo "   (or your custom domain once configured)"