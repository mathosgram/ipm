#!/bin/bash

# IPM Build and Test Script
set -e

echo "🚀 Building IPM (Imoogle Prompt Markup)..."

# Check if required tools are installed
command -v npm >/dev/null 2>&1 || { echo "❌ npm is required but not installed. Aborting." >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "❌ python3 is required but not installed. Aborting." >&2; exit 1; }

echo "📦 Installing dependencies..."
npm install

echo "🔧 Building VS Code extension..."
npm run build-extension

echo "🔧 Building CLI..."
npm run build-cli

echo "🔧 Building webview..."
npm run build-webview

echo "📋 Running tests..."
npm test

echo "📦 Packaging VS Code extension..."
if command -v vsce >/dev/null 2>&1; then
    vsce package --out ipm-extension.vsix
    echo "✅ VS Code extension packaged as ipm-extension.vsix"
else
    echo "⚠️  vsce not found. Install with: npm install -g vsce"
fi

echo "🐍 Building Python package..."
cd python
if command -v python3 >/dev/null 2>&1; then
    python3 -m pip install build
    python3 -m build
    echo "✅ Python package built in python/dist/"
else
    echo "⚠️  Python3 not found. Skipping Python package build."
fi
cd ..

echo "🧪 Running smoke tests..."

# Test that the extension can be installed (dry run)
if [ -f "ipm-extension.vsix" ]; then
    echo "✅ Extension VSIX file created successfully"
else
    echo "❌ Extension VSIX file not found"
    exit 1
fi

# Check if Python package was built
if [ -d "python/dist" ] && [ "$(ls -A python/dist)" ]; then
    echo "✅ Python package built successfully"
else
    echo "⚠️  Python package not built"
fi

echo "🎉 Build completed successfully!"
echo ""
echo "📋 Next steps:"
echo "1. Test the extension: code --install-extension ipm-extension.vsix"
echo "2. Publish to VS Code Marketplace: vsce publish"
echo "3. Publish npm package: npm publish"
echo "4. Publish Python package: cd python && twine upload dist/*"
echo ""
echo "For detailed deployment instructions, see deploy.md"