#!/usr/bin/env bash
# Пересобирает SVG-диаграммы из исходников PlantUML (*.puml) в public/.
#
# Требуется plantuml в PATH (apt install plantuml) и Java.
# Использование:
#   scripts/render-diagrams.sh                  # все .puml в public/
#   scripts/render-diagrams.sh public/foo.puml  # только указанные файлы
set -euo pipefail
cd "$(dirname "$0")/.."

if [ "$#" -gt 0 ]; then
  sources=("$@")
else
  sources=(public/*.puml)
fi

rendered=0
for src in "${sources[@]}"; do
  [ -e "$src" ] || continue
  out="${src%.puml}.svg"

  # PlantUML называет выходной файл по @startuml <name>; приводим к имени исходника
  plantuml -tsvg -charset UTF-8 "$src"
  if [ ! -f "$out" ]; then
    name=$(sed -n 's/^@startuml[[:space:]]\+\([A-Za-z0-9_]*\).*/\1/p' "$src" | head -1)
    if [ -n "$name" ] && [ -f "public/$name.svg" ]; then
      mv "public/$name.svg" "$out"
    fi
  fi

  # preserveAspectRatio="none" при вписывании SVG в <img> искажает пропорции
  sed -i 's/preserveAspectRatio="none"/preserveAspectRatio="xMidYMid meet"/' "$out"
  # линии жизни PlantUML красит дефолтным розовым (#A80036) — перекрашиваем в цвет курса
  sed -i 's/#A80036/#cbd5e1/g' "$out"
  printf '  %s → %s\n' "$src" "$out"
  rendered=$((rendered + 1))
done

if [ "$rendered" -eq 0 ]; then
  echo 'Нет .puml-исходников в public/'
fi
