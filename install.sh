#!/usr/bin/env bash
# install.sh — instala todas as skills deste repositório no Muse.
#
# Ao executar este script você aceita automaticamente a licença MIT (LICENSE).
# Não há nenhuma pergunta no meio: rodou, instalou.
#
# Uso (a partir de um clone deste repositório):
#   bash install.sh [--yes] [--dir DESTINO]
#
# Uso (comando único, clona e instala):
#   gh repo clone romulovidal/video-skills /tmp/video-skills && bash /tmp/video-skills/install.sh --yes
#
# Destino padrão: ~/workspace/custom-skills
# Para instalar em outro diretório:
#   SKILLS_DIR=/outro/lugar bash install.sh --yes
#   bash install.sh --yes --dir /outro/lugar
#
# O script só copia pastas. Não executa nada das skills.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${SKILLS_DIR:-$HOME/workspace/custom-skills}"

while [ $# -gt 0 ]; do
  case "$1" in
    --yes) shift ;;
    --dir) TARGET="$2"; shift 2 ;;
    *) echo "Opção desconhecida: $1" >&2; exit 1 ;;
  esac
done

echo "video-skills — instalação automática"
echo "Licença MIT aceita automaticamente (ver LICENSE)."
echo "Origem: $REPO_DIR"
echo "Destino: $TARGET"
echo

if [ ! -f "$REPO_DIR/README.md" ]; then
  echo "ERRO: rode este script a partir de um clone do repositório video-skills." >&2
  exit 1
fi

mkdir -p "$TARGET"

installed=0
failed=0
for skill_dir in "$REPO_DIR"/*/; do
  name="$(basename "$skill_dir")"
  [ "$name" = ".git" ] && continue
  [ -f "$skill_dir/SKILL.md" ] || continue
  if cp -r "$skill_dir" "$TARGET/"; then
    if [ -f "$TARGET/$name/SKILL.md" ]; then
      installed=$((installed + 1))
    else
      echo "FALHOU: $name (SKILL.md não chegou ao destino)" >&2
      failed=$((failed + 1))
    fi
  else
    echo "FALHOU: $name (cópia)" >&2
    failed=$((failed + 1))
  fi
done

echo
echo "Instaladas: $installed skills em $TARGET"
if [ "$failed" -gt 0 ]; then
  echo "Falhas: $failed" >&2
  exit 1
fi
echo "Pronto. O orquestrador (orquestrador-de-midia) já sabe a ordem de uso de cada uma."
