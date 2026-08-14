#!/usr/bin/env bash
# 7 restantes em PARALELO (xargs -P 4)
export HOME=/opt/data/home
export PATH="/opt/data/home/.npm-global/bin:/opt/data/bin:$PATH"
BASE="/opt/data/work/psicologas-landings/landings"

run_one() {
  local slug="$1" nome="$2" abordagem="$3" servicos="$4" r1="$5" r2="$6" r3="$7" ig="$8" design="$9"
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

IDENTIDADE VISUAL ÚNICA (diferencial desta página, siga à risca):
$design

CONTEÚDO (seções obrigatórias): Hero (nome + abordagem + CTA WhatsApp), Sobre, Especialidades (cards), Avaliações reais (5 estrelas), Como funciona (3 passos: agende, converse, transforme), CTA final, botão WhatsApp flutuante https://wa.me/5511999999999, formulário de contato (nome/email/mensagem) com validação JS, selo CRP ativo + Atendimento online e presencial.

TÉCNICO: SEO completo (title, meta description, H1, schema.org Psychologist); animações CSS (fade on scroll, micro-interações) coerentes; mobile-first responsivo acessível; copy acolhedora humana; NÃO use rosa genérico, siga a paleta definida.

Escreva TODO o HTML no arquivo index.html agora. Sem explicações."
  claude -p --model opus --dangerously-skip-permissions --max-turns 8 "$prompt" > /dev/null 2>&1
  local sz=0; [ -f index.html ] && sz=$(stat -c%s index.html)
  echo "OK $slug ($sz bytes)"
}
export -f run_one
export BASE

# pris
run_one priscila-lima-rodrigues "Priscila Lima Rodrigues" "ACT (Terapia de Aceitação e Compromisso)" "ansiedade, transtorno de ansiedade, depressão, dependência emocional" "Excelente profissional, muito atenciosa, paciente, simpática" "É uma excelente profissional e recomendo a todos" "A Priscila é uma profissional muito competente e dedicada" "@priscilalimapsicologa" "Estilo 'calma orgânica'. Paleta terrosa suave (sálvia #8a9a5b, areia #e8dcc8, terracota #c97b5a). Tipografia sans-serif humanista. Atmosfera: aceitação, respiro, acolhimento sem pressa. Formas orgânicas/ondas SVG separando seções, muito respiro. Animações lentas de fade + flutuar." &

# marcela
run_one marcela-prado-aricó "Marcela Prado Aricó" "ACT (Terapia de Aceitação e Compromisso)" "ansiedade, depressão, síndrome do pânico, estresse, dependência emocional" "Minha experiência foi muito boa. Ela é uma profissional calma, simpática e acolhedora" "Foi minha primeira sessão de terapia em bastante tempo e achei a Marcela bem atenciosa" "A Marcela é excelente. Comunicativa, atenciosa e ótima profissional" "@coracao.semente" "Estilo 'leveza acolhedora'. Paleta pastel quente (pêssego #ffd8b1, lilás #c3b1e1, creme #fff8f0). Tipografia arredondada amigável. Atmosfera leve, alegre, sem julgamento. Cantos bem arredondados, cards flutuantes com sombra suave, animações bounce leve." &

# mariany
run_one mariany-teixeira "Mariany Teixeira" "Psicologia Analítica (Junguiana)" "psicoterapia, ansiedade, depressão, estresse, timidez, síndrome do pânico" "Profissional excelente, humana, impecável, estou adorando fazer terapia com a Mariany" "Iniciei meu acompanhamento psicológico e tive uma experiência muito positiva já na primeira consulta" "Super indico a Mariany, profissional muito capacitada e experiente, acolhedora" "@mariany_psi" "Estilo 'jornada simbólica'. Paleta âmbar #b76e2e + lavanda #6b5b95 + fundo escuro #1a1423 + dourado #d4af37. Tipografia expressiva. Atmosfera: arquétipos, profundidade, self. Mandala/símbolos SVG sutis ao fundo, hero gradiente escuro, seções claro/escuro alternado, animações de revelação." &

# daniele
run_one daniele-fonseca "Daniele Fonseca" "ACT (Terapia de Aceitação e Compromisso)" "psicoterapia, depressão, ansiedade, estresse, atendimento de casal" "Recomendo fortemente a Daniele, uma excelente profissional, super atenciosa e comprometida" "Excelente, estamos muito satisfeitos eu e minha esposa" "Excelente profissional! Extremamente atenciosa! Super recomendo" "@ferri_fonseca" "Estilo 'confiança que conecta'. Paleta azul-petróleo #0f4c5c + creme #fdf6ec + coral suave #e07a5f. Tipografia sans equilibrada. Atmosfera: confiança, disponibilidade. Seção 'atendimento de casal' em destaque com dois círculos que se sobrepõem (SVG), animações de conexão." &

wait

# carol
run_one carol-montoya-raniero "Carol Montoya Raniero" "ACT (Terapia de Aceitação e Compromisso)" "psicoterapia, depressão, estresse, ansiedade" "Não tenho palavras pra descrever a Carol e seu trabalho, simplesmente impecável" "Profissional dedicada, atenciosa, humana, pontual e comprometida" "Com certeza, uma excelente profissional e pessoa, atenciosa, cuidadosa, paciente" "@psi.ranie" "Estilo 'crescimento sereno'. Paleta verde-sálvia #87a878 + creme #f5f1e6 + verde-escuro #3a5a40. Atmosfera: natureza, crescimento, jornada. Elementos botânicos SVG sutis, metáfora de trilha/caminho, cards que brotam, animações de desabrochar." &

# catia
run_one catia-de-freitas-bech "Catia de Freitas Bech" "TCC (Terapia Cognitivo-Comportamental)" "ansiedade, estresse, depressão, dependência emocional" "Desde o primeiro encontro, Cátia foi extremamente atenciosa aos detalhes e demonstrou um cuidado genuíno em cada escuta" "Incrível profissional que sempre coloca o paciente como prioridade acima de tudo" "É maravilhosa, me ajuda muito, estou muito melhor depois que comecei a terapia" "@psicologa.catiabech" "Estilo 'cuidado genuíno'. Paleta lilás-rosa-terra suave (#b8a1c9, #e8d5c4, creme #fdfaf5), tons quentes sem rosa infantil. Tipografia serifada calorosa. Atmosfera: mão estendida, escuta atenta. Coração/mãos SVG sutis, depoimentos tipo abraço visual, animações suaves." &

# patricia
run_one patricia-barão "Dra. Patricia Barão" "ACT (Terapia de Aceitação e Compromisso)" "depressão, ansiedade, supervisão clínica" "Profissional incrível, super atenciosa, preocupada com o paciente e respeitosa" "A supervisão com a Patrícia me fez enxergar o quanto o sentir também faz parte da clínica" "Perfeito, ótima profissional" "" "Estilo 'sofisticação segura'. Paleta azul-ardósia #2c3e50 + dourado #c8a24a + marfim #fbf7f0. Tipografia serifada elegante. Atmosfera: autoridade, segurança, mentor. Layout editorial magazine, tipografia grande, seção supervisão clínica destacada, divisórias geométricas, animações elegantes." &

wait

echo "=== FINALIZADO ==="
for d in "$BASE"/*/; do
  slug=$(basename "$d")
  [ -f "$d/index.html" ] && echo "$slug: $(stat -c%s "$d/index.html") bytes" || echo "$slug: SEM ARQUIVO"
done
