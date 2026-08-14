#!/usr/bin/env bash
# Regenera as 10 landings com UI/UX ÚNICA por psicóloga (baseado na abordagem + contexto)
export HOME=/opt/data/home
export PATH="/opt/data/home/.npm-global/bin:/opt/data/bin:$PATH"
BASE="/opt/data/work/psicologas-landings/landings"

# Cada entrada: slug | nome | abordagem | especialidades | r1 | r2 | r3 | ig | DESIGN_BRIEF
# DESIGN_BRIEF é o que diferencia cada uma (paleta, tipografia, atmosfera, layout)

run_one() {
  local slug="$1"
  shift
  local nome="$1" abordagem="$2" servicos="$3" r1="$4" r2="$5" r3="$6" ig="$7" design="$8"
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

IDENTIDADE VISUAL ÚNICA (este é o diferencial desta página, siga à risca):
$design

CONTEÚDO (seções obrigatórias):
1. Hero (nome + abordagem + CTA WhatsApp) com atmosfera da identidade acima
2. Sobre (fala da pessoa, abordagem, com o tom visual definido)
3. Especialidades (cards)
4. Avaliações reais (as 3 frases acima) com 5 estrelas
5. Como funciona (3 passos: agende, converse, transforme)
6. CTA final
7. Botão WhatsApp flutuante https://wa.me/5511999999999
8. Formulário de contato (nome, email, mensagem) com validação JS
9. Selo CRP ativo + Atendimento online e presencial

TÉCNICO:
- SEO completo (title, meta description, H1, schema.org Psychologist)
- Animações CSS (fade-in on scroll, micro-interações) coerentes com a identidade
- Mobile-first, responsivo, acessível (contraste ok)
- Copy acolhedora, profissional, humana, falando direto com quem busca ajuda
- NÃO use rosa genérico; siga a paleta da identidade definida

Escreva TODO o HTML no arquivo index.html agora. Sem explicações."

  claude -p --model opus --dangerously-skip-permissions --max-turns 8 "$prompt" > /dev/null 2>&1
  local sz=0
  [ -f index.html ] && sz=$(stat -c%s index.html)
  echo "OK $slug ($sz bytes)"
}
export -f run_one
export BASE

# Fabiana Carreiro Leme — TCC, ansiedade/relacionamentos, 48 aval. → "estruturada mas calorosa"
run_one fabiana-carreiro-leme "Fabiana Carreiro Leme" "TCC (Terapia Cognitivo-Comportamental)" "ansiedade, relacionamentos, depressão, estresse, timidez, dependência emocional" "Excelente profissional, muito calma e comunicação bem clara" "Excelente, muito atenciosa, gostei bastante e voltarei mais vezes" "Fabiana é excelente, faz intervenções pontuais com empatia e um maravilhoso manejo" "@psicologafabianaleme" \
"Estilo 'clareza que acolhe'. Paleta azul-serenidade profundo (#1e3a5f) + creme (#f7f3ec) + accent turquesa suave (#4ecdc4). Tipografia sans-serif moderna (Inter/System) com headings fortes. Layout em grid limpo e estruturado, cards com cantos suaves. Atmosfera: ordem, segurança, direção. Micro-animações sutis de deslizar nos cards. Diferencial: seção 'como funciona' em timeline horizontal de 3 passos bem marcada."

# Maria Cristina Zago — Psicanálise, ~30 anos clínica, 35 aval. → "clássica, profunda, acolhedora"
run_one maria-cristina-zago "Dra. Maria Cristina Zago" "Psicanálise" "psicanálise, terapia de casal" "Excelentíssima profissional, nos traz um conforto e um acalento durante a sessão" "Primeira consulta tranquila e bem interessante" "Excelente atendimento, profissional atenciosa e focada" "" \
"Estilo 'consultório clássico de psicanálise'. Paleta vinho profundo (#4a1d2f) + dourado (#c9a227) + off-white (#faf6f0). Tipografia serifada elegante (Georgia/Didot) com espaçamento generoso. Atmosfera: acolhimento, escuta, tradição de décadas. Layout vertical sereno, muito espaço branco. Diferencial: citação/quote grande central, fundo com textura sutil de papel. Animações de fade suave."

# Tatiane Gutierrez — TCC, 33 aval. → "acolhimento + progresso"
run_one tatiane-gutierrez "Dra. Tatiane Gutierrez" "TCC (Terapia Cognitivo-Comportamental)" "depressão, ansiedade, estresse" "Excelente profissional, tenta compreender os problemas em todos os contextos, vejo melhora a cada sessão" "Ótima profissional! Me senti acolhida e vou continuar com o tratamento" "Foi primeira consulta, mas senti mais segurança e propriedade com o tratamento indicado" "" \
"Estilo 'progresso visível'. Paleta verde-menta (#2a9d8f) + branco + grafite (#264653) + accent laranja suave (#e9c46a). Tipografia sans-serif arredondada. Atmosfera: evolução, clareza, confiança. Diferencial: barra/gráfico sutil de 'evolução a cada sessão' e cards de especialidades com ícones. Animações de crescer/subir."

# Priscila Lima Rodrigues — ACT, 18 aval. → "aceitação, paciência, acolhimento"
run_one priscila-lima-rodrigues "Priscila Lima Rodrigues" "ACT (Terapia de Aceitação e Compromisso)" "ansiedade, transtorno de ansiedade, depressão, dependência emocional" "Excelente profissional, muito atenciosa, paciente, simpática" "É uma excelente profissional e recomendo a todos" "A Priscila é uma profissional muito competente e dedicada" "@priscilalimapsicologa" \
"Estilo 'calma orgânica'. Paleta terrosa suave (sálvia #8a9a5b, areia #e8dcc8, terracota suave #c97b5a). Tipografia sans-serif humanista, suave. Atmosfera: aceitação, respiro, acolhimento sem pressa. Diferencial: formas orgânicas/ondas (SVG curvas) separando seções, bastante respiro. Animações lentas de fade + leve flutuar."

# Marcela Prado Aricó — ACT, 17 aval. → "leve, divertida, acolhedora"
run_one marcela-prado-aricó "Marcela Prado Aricó" "ACT (Terapia de Aceitação e Compromisso)" "ansiedade, depressão, síndrome do pânico, estresse, dependência emocional" "Minha experiência foi muito boa. Ela é uma profissional calma, simpática e acolhedora" "Foi minha primeira sessão de terapia em bastante tempo e achei a Marcela bem atenciosa" "A Marcela é excelente. Comunicativa, atenciosa e ótima profissional" "@coracao.semente" \
"Estilo 'leveza acolhedora'. Paleta pastel quente (pêssego #ffd8b1, lilás suave #c3b1e1, creme #fff8f0). Tipografia arredondada amigável. Atmosfera: leve, alegre, sem julgamento. Diferencial: cantos bem arredondados, emojis/símbolos sutis, cards flutuantes com sombra suave. Animações de 'bounce' leve e fade."

# Mariany Teixeira — Junguiana, 15 aval. → "artística, simbólica, profunda"
run_one mariany-teixeira "Mariany Teixeira" "Psicologia Analítica (Junguiana)" "psicoterapia, ansiedade, depressão, estresse, timidez, síndrome do pânico" "Profissional excelente, humana, impecável, estou adorando fazer terapia com a Mariany" "Iniciei meu acompanhamento psicológico e tive uma experiência muito positiva já na primeira consulta" "Super indico a Mariany, profissional muito capacitada e experiente, acolhedora" "@mariany_psi" \
"Estilo 'jornada simbólica'. Paleta âmbar (#b76e2e) + lavanda (#6b5b95) + fundo escuro profundo (#1a1423) com detalhes dourados (#d4af37). Tipografia expressiva (serifada + accent cursiva). Atmosfera: arquétipos, profundidade, self. Diferencial: mandala/símbolos SVG sutis ao fundo, hero com gradiente escuro e texto iluminado, seções com contraste claro/escuro alternado. Animações de revelação."

# Daniele Fonseca — ACT, 14 aval. (casais tb) → "confiança, disponibilidade"
run_one daniele-fonseca "Daniele Fonseca" "ACT (Terapia de Aceitação e Compromisso)" "psicoterapia, depressão, ansiedade, estresse, atendimento de casal" "Recomendo fortemente a Daniele, uma excelente profissional, super atenciosa e comprometida" "Excelente, estamos muito satisfeitos eu e minha esposa" "Excelente profissional! Extremamente atenciosa! Super recomendo" "@ferri_fonseca" \
"Estilo 'confiança que conecta'. Paleta azul-petróleo (#0f4c5c) + creme (#fdf6ec) + accent coral suave (#e07a5f). Tipografia sans-serif equilibrada. Atmosfera: confiança, acolhimento, disponibilidade. Diferencial: seção de 'atendimento de casal' em destaque com dois círculos que se sobrepõem (SVG), tom de parceria. Animações de conexão."

# Carol Montoya Raniero — ACT, 9 aval. → "jornada de autoconhecimento"
run_one carol-montoya-raniero "Carol Montoya Raniero" "ACT (Terapia de Aceitação e Compromisso)" "psicoterapia, depressão, estresse, ansiedade" "Não tenho palavras pra descrever a Carol e seu trabalho, simplesmente impecável" "Profissional dedicada, atenciosa, humana, pontual e comprometida" "Com certeza, uma excelente profissional e pessoa, atenciosa, cuidadosa, paciente" "@psi.ranie" \
"Estilo 'crescimento sereno'. Paleta verde-sálvia (#87a878) + creme (#f5f1e6) + accent verde-escuro (#3a5a40). Atmosfera: natureza, crescimento, jornada. Diferencial: elementos botânicos (folhas/galhos SVG) sutis, metáfora de 'caminho' com trilha visual, cards que brotam. Animações de crescer/desabrochar."

# Catia de Freitas Bech — TCC, 5 aval. → "cuidado genuíno, prioridade ao paciente"
run_one catia-de-freitas-bech "Catia de Freitas Bech" "TCC (Terapia Cognitivo-Comportamental)" "ansiedade, estresse, depressão, dependência emocional" "Desde o primeiro encontro, Cátia foi extremamente atenciosa aos detalhes e demonstrou um cuidado genuíno em cada escuta" "Incrível profissional que sempre coloca o paciente como prioridade acima de tudo" "É maravilhosa, me ajuda muito, estou muito melhor depois que comecei a terapia" "@psicologa.catiabech" \
"Estilo 'cuidado genuíno'. Paleta lilás-rosa-terra suave (#b8a1c9, #e8d5c4, creme #fdfaf5) - tons quentes e acolhedores (sem rosa infantil). Tipografia serifada calorosa. Atmosfera: mão estendida, escuta atenta, cuidado. Diferencial: coração/mãos SVG sutis, depoimentos em destaque tipo 'abraço visual', tom muito humano. Animações suaves."

# Patricia Barão — ACT, 24 aval. (supervisão clínica) → "sofisticada, segura, mentora"
run_one patricia-barão "Dra. Patricia Barão" "ACT (Terapia de Aceitação e Compromisso)" "depressão, ansiedade, supervisão clínica" "Profissional incrível, super atenciosa, preocupada com o paciente e respeitosa" "A supervisão com a Patrícia me fez enxergar o quanto o sentir também faz parte da clínica" "Perfeito, ótima profissional" "" \
"Estilo 'sofisticação segura'. Paleta azul-ardósia (#2c3e50) + dourado (#c8a24a) + marfim (#fbf7f0). Tipografia serifada elegante + sans. Atmosfera: autoridade, segurança, mentor. Diferencial: layout editorial magazine, tipografia grande, seção 'supervisão clínica' destacada, divisórias geométricas. Animações de revelação elegante."

echo "=== FINALIZADO ==="
for d in "$BASE"/*/; do
  slug=$(basename "$d")
  if [ -f "$d/index.html" ]; then
    echo "$slug: $(stat -c%s "$d/index.html") bytes"
  else
    echo "$slug: SEM ARQUIVO"
  fi
done
