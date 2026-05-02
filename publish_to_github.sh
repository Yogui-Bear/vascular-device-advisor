#!/bin/bash
# =============================================================
# Script para publicar la skill en GitHub
# Ejecuta este script desde tu terminal local DESPUÉS de
# descargar los archivos del skill.
# =============================================================

set -e

# ── CONFIGURA AQUÍ TU USUARIO DE GITHUB ──────────────────────
GITHUB_USER="TU_USUARIO_GITHUB"
REPO_NAME="vascular-device-advisor"
# ─────────────────────────────────────────────────────────────

echo "🩺 Publicando Vascular Device Advisor en GitHub..."
echo ""

# 1. Inicializar repositorio git local
cd "$(dirname "$0")"
git init
git add .
git commit -m "feat: initial release — Vascular Device Advisor skill

Skill de Claude AI para médicos especialistas en patología vascular.
Incluye:
- Selección de dispositivo médico según caso clínico
- Consulta de eventos adversos en MAUDE (FDA)
- Localización de IFUs oficiales
- Adquisición vía WololooMedical

Referencias: dispositivos-vasculares.md, anatomia-vascular.md, maude-guide.md"

# 2. Crear repo en GitHub (requiere GitHub CLI instalado)
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI detectado. Creando repositorio..."
    gh repo create "$REPO_NAME" \
        --public \
        --description "🩺 Claude skill para médicos: selección de dispositivos vasculares, eventos adversos MAUDE, IFUs y adquisición en WololooMedical" \
        --push \
        --source .
    
    echo ""
    echo "✅ ¡Repositorio publicado en:"
    echo "   https://github.com/$GITHUB_USER/$REPO_NAME"

else
    # Sin GitHub CLI: instrucciones manuales
    echo "⚠️  GitHub CLI no instalado. Sigue estos pasos manuales:"
    echo ""
    echo "1. Ve a https://github.com/new y crea un repo llamado: $REPO_NAME"
    echo "   - Public ✅"
    echo "   - No añadas README (ya lo tenemos)"
    echo ""
    echo "2. Luego ejecuta:"
    echo "   git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
    echo "3. (Opcional) Añade topics al repo en GitHub:"
    echo "   medical-device, vascular-surgery, claude-skill, maude-fda, healthcare-ai"
fi

echo ""
echo "🏷️  Topics recomendados para el repositorio:"
echo "   medical-device | vascular-surgery | claude-skill | maude-fda | healthcare-ai"
echo "   interventional-radiology | stent | thrombectomy | endovascular"
