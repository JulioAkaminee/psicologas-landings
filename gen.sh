#!/usr/bin/env bash
# Gera as 10 landings em paralelo usando Claude Code (auto-approve)
export HOME=/opt/data/home
export PATH="/opt/data/home/.npm-global/bin:/opt/data/bin:$PATH"
BASE="/opt/data/work/psicologas-landings/landings"

declare -A TASK=(
  [fabiana-carreiro-leme]="Fabiana Carreiro Leme|TCC|ansiedade, relacionamentos, depressão, estresse, timidez, dependência emocional|Excelente profissional, muito calma e comunicação bem clara|Excelente, muito atenciosa, gostei bastante e voltarei mais vezes|Fabiana é excelente, faz intervenções pontuais com empatia e um maravilhoso manejo|@psicologafabianaleme"
  [maria-cristina-zago]="Dra. Maria Cristina Zago|Psicanálise|psicanálise, terapia de casal|Excelentíssima profissional, nos traz um conforto e um acalento durante a sessão|Primeira consulta tranquila e bem interessante|Excelente atendimento, profissional atenciosa e focada|"
  [tatiane-gutierrez]="Dra. Tatiane Gutierrez|TCC|depressão, ansiedade, estresse|Excelente profissional, tenta compreender os problemas em todos os contextos, vejo melhora a cada sessão|Ótima profissional! Me senti acolhida e vou continuar com o tratamento|Foi primeira consulta, mas senti mais segurança e propriedade com o tratamento indicado|"
  [priscila-lima-rodrigues]="Priscila Lima Rodrigues|ACT|ansiedade, transtorno de ansiedade, depressão, dependência emocional|Excelente profissional, muito atenciosa, paciente, simpática|É uma excelente profissional e recomendo a todos|A Priscila é uma profissional muito competente e dedicada|@priscilalimapsicologa"
  [marcela-prado-arico]="Marcela Prado Aricó|ACT|ansiedade, depressão, síndrome do pânico, estresse, dependência emocional|Minha experiência foi muito boa. Ela é uma profissional calma, simpática e acolhedora|Foi minha primeira sessão de terapia em bastante tempo e achei a Marcela bem atenciosa|A Marcela é excelente. Comunicativa, atenciosa e ótima profissional|@coracao.semente"
  [mariany-teixeira]="Mariany Teixeira|Junguiana|psicoterapia, ansiedade, depressão, estresse, timidez, síndrome do pânico|Profissional excelente, humana, impecável, estou adorando fazer terapia com a Mariany|Iniciei meu acompanhamento psicológico e tive uma experiência muito positiva já na primeira consulta|Super indico a Mariany, profissional muito capacitada e experiente, acolhedora|@mariany_psi"
  [daniele-fonseca]="Daniele Fonseca|ACT|psicoterapia, depressão, ansiedade, estresse|Recomendo fortemente a Daniele, uma excelente profissional, super atenciosa e comprometida|Excelente, estamos muito satisfeitos eu e minha esposa|Excelente profissional! Extremamente atenciosa! Super recomendo|@ferri_fonseca"
  [carol-montoya-raniero]="Carol Montoya Raniero|ACT|psicoterapia, depressão, estresse, ansiedade|Não tenho palavras pra descrever a Carol e seu trabalho, simplesmente impecável|Profissional dedicada, atenciosa, humana, pontual e comprometida|Com certeza, uma excelente profissional e pessoa, atenciosa, cuidadosa, paciente|@psi.ranie"
  [catia-de-freitas-bech]="Catia de Freitas Bech|TCC|ansiedade, estresse, depressão, dependência emocional|Desde o primeiro encontro, Cátia foi extremamente atenciosa aos detalhes e demonstrou um cuidado genuíno em cada escuta|Incrível profissional que sempre coloca o paciente como prioridade|É maravilhosa, me ajuda muito, estou muito melhor depois que comecei a terapia|@psicologa.catiabech"
  [patricia-barao]="Dra. Patricia Barão|ACT|depressão, ansiedade|Profissional incrível, super atenciosa, preocupada com o paciente e respeitosa|A supervisão com a Patrícia me fez enxergar o quanto o sentir também faz parte da clínica|Perfeito, ótima profissional|"
)

run_one() {
  local slug="$1"
  local data="${TASK[$slug]}"
  IFS='|' read -r nome abordagem servicos r1 r2 r3 ig <<< "$data"
  cd "$BASE/$slug" || return 1

  local prompt="Escreva o arquivo index.html (use a ferramenta Write). Landing page completa e self-contained (HTML único, CSS inline, JS vanilla inline) para a psicóloga $nome.
ABORDAGEM: $abordagem
ESPECIALIDADES: $servicos
INSTAGRAM: $ig
ATENDE: presencial e online em Bragança Paulista/SP

AVALIAÇÕES REAIS (use exatamente estas 3):
- \"$r1\"
- \"$r2\"
- \"$r3\"

REQUISITOS:
1. Design moderno, clean, profissional, mobile-first, responsivo
2. Paleta suave (tons de verde/azul claro ou terrosos, NÃO rosa)
3. Animações CSS: fade-in on scroll, micro-interações em botões
4. SEO: title, meta description, H1, schema.org (Psychologist)
5. Seções: Hero (nome + abordagem + CTA WhatsApp), Sobre, Especialidades, Avaliações reais (as 3 frases acima), Como funciona (3 passos: agende, converse, transforme), CTA final
6. Botão WhatsApp flutuante com link https://wa.me/5511999999999
7. Formulário de contato (nome, email, mensagem) com validação JS
8. Selo CRP ativo + selo Atendimento online e presencial
9. Copy acolhedora, profissional, humana, falando direto com quem busca ajuda
Escreva TODO o HTML no arquivo index.html agora. Sem explicações, apenas escreva o arquivo."

  claude -p --model opus --dangerously-skip-permissions --max-turns 8 "$prompt" > /dev/null 2>&1
  local sz=0
  [ -f index.html ] && sz=$(stat -c%s index.html)
  echo "OK $slug ($sz bytes)"
}
export -f run_one
export BASE TASK

for slug in "${!TASK[@]}"; do echo "$slug"; done | xargs -P 4 -I {} bash -c 'run_one "$@"' _ {}

echo "=== FINALIZADO ==="
for d in "$BASE"/*/; do
  slug=$(basename "$d")
  if [ -f "$d/index.html" ]; then
    echo "$slug: $(stat -c%s "$d/index.html") bytes"
  else
    echo "$slug: SEM ARQUIVO"
  fi
done
