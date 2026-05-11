#!/bin/bash
# ──────────────────────────────────────────────────────────────
# Para Colorear — Servidor local para Ubuntu
# Ejecuta este script y luego abre http://localhost:8080
# ──────────────────────────────────────────────────────────────

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PORT=8080

echo ""
echo "  ╔══════════════════════════════════════╗"
echo "  ║        PARA COLOREAR — PWA           ║"
echo "  ╠══════════════════════════════════════╣"
echo "  ║  Servidor iniciado en:               ║"
echo "  ║  http://localhost:$PORT               ║"
echo "  ║                                      ║"
echo "  ║  Para instalar en Ubuntu:            ║"
echo "  ║  Abre la URL en Chrome/Edge y        ║"
echo "  ║  haz clic en el ícono ⊕ de la        ║"
echo "  ║  barra de direcciones                ║"
echo "  ║                                      ║"
echo "  ║  Ctrl+C para detener el servidor     ║"
echo "  ╚══════════════════════════════════════╝"
echo ""

# Open browser automatically
if command -v xdg-open &> /dev/null; then
  sleep 1 && xdg-open "http://localhost:$PORT/colorear.html" &
elif command -v google-chrome &> /dev/null; then
  sleep 1 && google-chrome "http://localhost:$PORT/colorear.html" &
fi

# Start Python server
cd "$SCRIPT_DIR"
python3 -m http.server $PORT
