#!/usr/bin/env bash
# Revisão/polimento frontend das 10 landings com Opus + skill frontend-polish
export HOME=/opt/data/home
export PATH="/opt/data/home/.npm-global/bin:/opt/data/bin:$PATH"
BASE="/opt/data/work/psicologas-landings/landings"
SKILL="/opt/data/work/psicologas-landings/.claude/skills/frontend-polish/SKILL.md"

polish_one() {
  local slug="$1"
  cd "$BASE/$slug" || return 1
  local prompt="Revise e polir o arquivo index.html existente neste diretório para nível de produção (pixel-perfect). Leia o arquivo, aplique a skill de frontend-polish e reescreva o arquivo completo melhorando tipografia, espaçamento, contraste WCAG AA, micro-interações, animações suaves (com prefers-reduced-motion), responsividade mobile-first, acessibilidade (aria/labels/semântica), performance, copy e SEO. MANTENHA a identidade visual única atual (paleta/atmosfera) e os dados reais (nome, abordagem, especialidades, as 3 avaliações exatas, whatsapp 5511999999999). Reescreva o arquivo index.html completo com a ferramenta Write."
  claude -p --model opus --dangerously-skip-permissions --max-turns 12 "$prompt" > /dev/null 2>&1
  local sz=0; [ -f index.html ] && sz=$(stat -c%s index.html)
  echo "POLISH OK $slug ($sz bytes)"
}
export -f polish_one
export BASE SKILL

for slug in fabiana-carreiro-leme maria-cristina-zago tatiane-gutierrez priscila-lima-rodrigues; do
  polish_one "$slug" &
done
wait

for slug in marcela-prado-aricó mariany-teixeira daniele-fonseca carol-montoya-raniero; do
  polish_one "$slug" &
done
wait

for slug in catia-de-freitas-bech patricia-barão; do
  polish_one "$slug" &
done
wait

echo "=== POLISH FINALIZADO ==="
for d in "$BASE"/*/; do
  slug=$(basename "$d")
  [ -f "$d/index.html" ] && echo "$slug: $(stat -c%s "$d/index.html") bytes" || echo "$slug: SEM ARQUIVO"
done
