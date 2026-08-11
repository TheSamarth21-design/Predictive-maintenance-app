#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
# build_web.sh — Build Flutter web for Vercel deployment
#
# Usage:
#   ./build_web.sh                                      # local dev (uses localhost)
#   ./build_web.sh https://foundryfloor-api.onrender.com/api/v1/   # production
# ─────────────────────────────────────────────────────────────────────────────
set -euo pipefail

API_BASE_URL="${1:-}"

echo "🔨 Building CastCare Flutter Web..."

if [ -n "$API_BASE_URL" ]; then
  echo "   API_BASE_URL = $API_BASE_URL"
  flutter build web --release --dart-define="API_BASE_URL=$API_BASE_URL"
else
  echo "   API_BASE_URL = (default localhost)"
  flutter build web --release
fi

# Copy vercel.json into build output so Vercel picks it up
cp vercel.json build/web/vercel.json

echo ""
echo "✅ Build complete! Output in build/web/"
echo ""
echo "To deploy to Vercel:"
echo "  cd build/web && vercel --prod"
echo ""
echo "Or drag-and-drop build/web/ in the Vercel dashboard."
